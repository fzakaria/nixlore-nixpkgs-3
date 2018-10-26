From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor another 130 python packages -> python-modules
Date: Fri, 26 Oct 2018 21:58:45 +0000
Message-ID: <49192.c433554652@nixpkgs.nixlore.dev>
In-Reply-To: <49192@nixpkgs.nixlore.dev>
References: <49192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49192#issuecomment-433554652
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several packages fail to build due to dependencies (not changed in this commit) so they were broken before the commits. **edit:** I have confirmed that these packages are already failing in staging before my additions. Would a separate PR be appropriate for fixing these? Since it has nothing specifically to do with this PR.

  - `fribidi-1.0.5` leads to pyacoustib, pydot_ng, pyqtgraph, qscintilla, runsnakerun, qutip to fail to build in 2.7 and 3.6

From `fribidi-1.0.51
```
WARNING: Unknown command line options: "auto_features"
This will become a hard error in a future Meson release.
Project name: fribidi
Native C compiler: /nix/store/10yq7kwlvbc6h658izmrlsspry1g9f3c-gcc-wrapper-7.3.0/bin/cc (gcc 7.3.0 "gcc (GCC) 7.3.0")
Build machine cpu family: x86_64
Build machine cpu: x86_64
Compiler for C supports arguments -ansi: YES
Compiler for C supports arguments -fvisibility=hidden: YES
Checking for function "memmove": YES
Checking for function "memset": YES
Checking for function "strdup": YES
Has header "stdlib.h": YES
Has header "string.h": YES
Has header "memory.h": YES
Has header "strings.h": YES
Has header "sys/times.h": YES
no configure script, doing nothing

```
  - `pylint` leads to `pamqp` to fail to build in 3.6
```
____________________ test_functional[missing_final_newline] ____________________

test_file = <test_functional.FunctionalTestFile object at 0x7ffff006bac8>

    @pytest.mark.parametrize("test_file", TESTS, ids=TESTS_NAMES)
    def test_functional(test_file):
        LintTest = LintModuleOutputUpdate(test_file) if UPDATE else LintModuleTest(test_file)
        LintTest.setUp()
>       LintTest._runTest()

pylint/test/test_functional.py:378:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <test_functional.LintModuleTest object at 0x7fffe500ef98>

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
```
  - `entrypoints` leads to `robotoframework-tools` to fail to build in 2.7
```
=================================== FAILURES ===================================
___________________________________ test_bad ___________________________________

    def test_bad():
        bad_path = [osp.join(samples_dir, 'packages3')]

        with warnings.catch_warnings(record=True) as w:
            group = entrypoints.get_group_named('entrypoints.test1', bad_path)

        assert 'bad' not in group
>       assert len(w) == 1
E       assert 2 == 1
E        +  where 2 = len([<warnings.WarningMessage object at 0x7ffff17852d0>, <warnings.WarningMessage object at 0x7ffff1766f10>])
```
I have confirmed that these packages are already failing in `staging` before my additions. Would a separate PR be appropriate for fixing these? Since it has nothing specifically to do with this PR.
