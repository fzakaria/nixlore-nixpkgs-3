From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fails compiling clang/llvm
Date: Thu, 14 Dec 2017 07:35:53 +0000
Message-ID: <32656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32656
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On nixos unstable, I have to compile clang apparently  but one test fail
```
-- Testing: 21404 tests, 4 threads --
Testing: 0 .. 10.. 20.. 30.. 40.. 50.. 60.. 70..
UNRESOLVED: LLVM :: Other/lit-unicode.txt (16749 of 21404)
******************** TEST 'LLVM :: Other/lit-unicode.txt' FAILED ********************
Exception during script execution:
Traceback (most recent call last):
  File "/tmp/nix-build-llvm-5.0.0.drv-0/llvm/utils/lit/lit/run.py", line 192, in _execute_test_impl
    result = test.config.test_format.execute(test, lit_config)
  File "/tmp/nix-build-llvm-5.0.0.drv-0/llvm/utils/lit/lit/formats/shtest.py", line 25, in execute
    self.execute_external)
  File "/tmp/nix-build-llvm-5.0.0.drv-0/llvm/utils/lit/lit/TestRunner.py", line 1181, in executeShTest
    res = _runShTest(test, litConfig, useExternalSh, script, tmpBase)
  File "/tmp/nix-build-llvm-5.0.0.drv-0/llvm/utils/lit/lit/TestRunner.py", line 1127, in _runShTest
    res = executeScript(test, litConfig, tmpBase, script, execdir)
  File "/tmp/nix-build-llvm-5.0.0.drv-0/llvm/utils/lit/lit/TestRunner.py", line 720, in executeScript
    f.write('{ ' + '; } &&\n{ '.join(commands) + '; }')
UnicodeEncodeError: 'ascii' codec can't encode characters in position 8-11: ordinal not in range(128)


********************
Testing: 0 .. 10.. 20.. 30.. 40.. 50.. 60.. 70.. 80.. 90.. 
Testing Time: 261.61s
********************
Unresolved Tests (1):
    LLVM :: Other/lit-unicode.txt

  Expected Passes    : 20587
  Expected Failures  : 131
  Unsupported Tests  : 685
  Unresolved Tests   : 1
make[3]: *** [CMakeFiles/check-all.dir/build.make:58: CMakeFiles/check-all] Error 1
make[3]: Leaving directory '/tmp/nix-build-llvm-5.0.0.drv-0/llvm/build'
make[2]: *** [CMakeFiles/Makefile2:158: CMakeFiles/check-all.dir/all] Error 2
make[2]: Leaving directory '/tmp/nix-build-llvm-5.0.0.drv-0/llvm/build'
make[1]: *** [CMakeFiles/Makefile2:165: CMakeFiles/check-all.dir/rule] Error 2
make[1]: Leaving directory '/tmp/nix-build-llvm-5.0.0.drv-0/llvm/build'
make: *** [Makefile:199: check-all] Error 2

```
Here is my locale, but my keyboard follows the US layout
```
$ locale                                                                                                                 
LANG=fr_FR.UTF-8
LC_CTYPE="fr_FR.UTF-8"
LC_NUMERIC="fr_FR.UTF-8"
LC_TIME="fr_FR.UTF-8"
LC_COLLATE="fr_FR.UTF-8"
LC_MONETARY="fr_FR.UTF-8"
LC_MESSAGES="fr_FR.UTF-8"
LC_PAPER="fr_FR.UTF-8"
LC_NAME="fr_FR.UTF-8"
LC_ADDRESS="fr_FR.UTF-8"
LC_TELEPHONE="fr_FR.UTF-8"
LC_MEASUREMENT="fr_FR.UTF-8"
LC_IDENTIFICATION="fr_FR.UTF-8"
LC_ALL=
```



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3, NixOS, 18.03pre122433.8a7b2f889dd (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(teto): `"nixos-17.09.2356.cb751f9b1c3, nixos-unstable-18.03pre121925.3eccd0b11d1"`
 - channels(root): `"nixos-17.09.2356.cb751f9b1c3"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32656
