From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ldc fails to build
Date: Sun, 26 Jan 2020 14:40:40 +0000
Message-ID: <78552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78552
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have tilix installed on my system one of the dependencies is ldc, which has dmd as a dependency. dmd fails to build 
**To Reproduce**
Steps to reproduce the behavior:
1. install tilix
2. ...
3. ...

**Expected behavior**
tilix installs 

**Screenshots**
```
 ... fail_compilation/testhtml2.html -O (-d -dw)
 ... fail_compilation/testhtml.html -O (-d -dw)
make[1]: Target 'run_all_tests' not remade because of errors.
make: *** [Makefile:413: start_all_tests] Error 2
make: Leaving directory '/build/ldc-1.16.0-src/tests/d2/dmd-testsuite'


The following tests passed:
        clean-dmd-testsuite-debug
        clean-dmd-testsuite

50% tests passed, 2 tests failed out of 4

Total Test time (real) = 488.95 sec

The following tests FAILED:
        1602 - dmd-testsuite-debug (Failed)
        1604 - dmd-testsuite (Failed)
Errors while running CTest
builder for '/nix/store/37vz9cxafw3y53b12fzax3ljlap1v2kl-ldc-1.16.0.drv' failed with exit code 8
cannot build derivation '/nix/store/98fdpza2rlx8aiprrygdip4q2z2mi20y-dmd-2.085.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0md02a60v9xqx1hkmlc155xskm1vhva8-tilix-unstable-2019-08-03.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kk8m73ss7lsdmg8jb9y0rqi8wckabzb7-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wpa0knsrbv70jpqpvaynx6hfv9ws2zvm-nixos-system-ford-19.09.1957.57c35c63004.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wpa0knsrbv70jpqpvaynx6hfv9ws2zvm-nixos-system-ford-19.09.1957.57c35c63004.drv' failed
```

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.8, NixOS, 19.09.1803.db5273ce2ab (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1957.57c35c63004, home-manager-19.09, nixos-hardware, oldstable-19.03.173684.c8db7a8a16e, unstable-20.03pre210531.73a59af35bb"`
 - channels(mog): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78552
