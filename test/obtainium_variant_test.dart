import 'package:flutter_test/flutter_test.dart';
import 'package:obtainium/providers/settings_provider.dart';
import 'package:obtainium/utils/string_utils.dart';

void main() {
  test('isObtainiumVariant recognises the push build', () {
    expect(isObtainiumVariant(obtainiumId), isTrue);
    expect(isObtainiumVariant('$obtainiumId.push'), isTrue);
    expect(isObtainiumVariant('$obtainiumId.pusher'), isFalse);
  });

  test('only the running build counts as installer when known', () {
    const own = '$obtainiumId.push';
    const store = 'com.android.vending';
    expect(isOwnInstallerPackage(own, ownPackage: own), isTrue);
    expect(isOwnInstallerPackage(obtainiumId, ownPackage: own), isFalse);
    expect(isOwnInstallerPackage(store, ownPackage: own), isFalse);
  });

  test('any Obtainium variant counts as installer when unknown', () {
    const store = 'com.android.vending';
    expect(isOwnInstallerPackage(obtainiumId, ownPackage: ''), isTrue);
    expect(isOwnInstallerPackage(store, ownPackage: ''), isFalse);
  });
}
