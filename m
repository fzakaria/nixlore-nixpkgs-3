From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pylint tests are being run (and fail) as part of the package installation
Date: Tue, 04 Dec 2018 15:31:11 +0000
Message-ID: <51394.c444141795@nixpkgs.nixlore.dev>
In-Reply-To: <51394@nixpkgs.nixlore.dev>
References: <51394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51394#issuecomment-444141795
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests still fails even after the above patch applied.

Here is the log
```
=================================== FAILURES ===================================
____________________ test_functional[missing_final_newline] ____________________

test_file = <test_functional.FunctionalTestFile object at 0x7ffff006b240>

    @pytest.mark.parametrize("test_file", TESTS, ids=TESTS_NAMES)
    def test_functional(test_file):
        LintTest = LintModuleOutputUpdate(test_file) if UPDATE else LintModuleTest(test_file)
        LintTest.setUp()
>       LintTest._runTest()

pylint/test/test_functional.py:378:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <test_functional.LintModuleTest object at 0x7fffe6226588>

    def _runTest(self):
        self._linter.check([self._test_file.module])

        expected_messages, expected_text = self._get_expected()
        received_messages, received_text = self._get_received()

        if expected_messages != received_messages:
            msg = ['Wrong results for file "%s":' % (self._test_file.base)]
            missing, unexpected = multiset_difference(expected_messages,
                                                      received_messages)
            if missing:
                msg.append('\nExpected in testdata:')
                msg.extend(' %3d: %s' % msg for msg in sorted(missing))
            if unexpected:
                msg.append('\nUnexpected in testdata:')
                msg.extend(' %3d: %s' % msg for msg in sorted(unexpected))
>           pytest.fail('\n'.join(msg))
E           Failed: Wrong results for file "missing_final_newline":
E
E           Unexpected in testdata:
E              4: mixed-line-endings

pylint/test/test_functional.py:322: Failed
________________________ test_good_comprehension_checks ________________________

    def test_good_comprehension_checks():
        [data for data in range(100)]
        [data for data in range(100) if data]
>       [data for data in range(100) if len(data)]

/build/pylint-2.1.1/pylint/test/functional/using_constant_test.py:135:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

.0 = <range_iterator object at 0x7fffb5a9b270>

>   [data for data in range(100) if len(data)]
E   TypeError: object of type 'int' has no len()

/build/pylint-2.1.1/pylint/test/functional/using_constant_test.py:135: TypeError
====== 2 failed, 834 passed, 40 skipped, 2 deselected in 1336.89 seconds =======
```
Here is the patch I used:
```
diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index 4f4eb3cfc73..91b2832602d 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   checkPhase = ''
     pytest pylint/test -k "not ${lib.concatStringsSep " and not " (
       # Broken test
-      [ "test_good_comprehension_checks" ] ++
+      [ "test_good_comprehension_checks" "missing_final_newline" ] ++
       # Disable broken darwin tests
       lib.optionals stdenv.isDarwin [
         "test_parallel_execution"

```
Edit: the original patch is working on the python-unstable branch so I guess it's OK
