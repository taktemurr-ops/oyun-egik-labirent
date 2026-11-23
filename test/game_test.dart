import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_egik_labirent/oyun_egik_labirent.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(egikConfig.title.length, 33);
    expect(egikConfig.tagline.length, 33);
    for (final s in egikConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler üretilir ve bot tarafından geçilir', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(egikRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: egikId, optionalMechanics: egikRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(egikRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
