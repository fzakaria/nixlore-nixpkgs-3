From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccacheStdenv does not pass libc tests
Date: Fri, 25 Apr 2014 09:58:41 +0000
Message-ID: <2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2387
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use ccacheStdenv. I use max-jobs 6, cores 6, use-chroot true, and the following .nixpkgs/config.nix for my user:

```
{ pkgs }:

{
  replaceStdenv = { pkgs }: pkgs.ccacheStdenv;

  packageOverrides = pkgs: {
    ccacheWrapper = pkgs.ccacheWrapper.override {
      extraConfig = ''
        CCACHE_COMPRESS=1
        CCACHE_DIR=/bin/.ccache
      '';
    };
  };
}
```

I ran `nix-shell ~/nixpkgs/ -A ccacheStdenv` as user.

Only showing the failed tests below:

```
=====================================================
   GNU coreutils 8.21: gnulib-tests/test-suite.log   
=====================================================

3 of 289 tests failed.  (28 tests were not run).  

.. contents:: :depth: 2


FAIL: test-fdutimensat (exit: 134)
==================================

test-utimens.h:103: assertion failed

FAIL: test-utimens (exit: 134)
==============================

test-utimens.h:130: assertion failed

FAIL: test-utimensat (exit: 134)
================================

test-utimens.h:119: assertion failed

======================================
3 of 289 tests failed
(28 tests were not run)
See gnulib-tests/test-suite.log
Please report to bug-coreutils@gnu.org
======================================
make[6]: *** [test-suite.log] Error 1
make[6]: Leaving directory `/tmp/nix-build-coreutils-8.21.drv-1/coreutils-8.21/gnulib-tests'
[q[qmake[5]: *** [check-TESTS] Error 2
make[5]: Leaving directory `/tmp/nix-build-coreutils-8.21.drv-1/coreutils-8.21/gnulib-tests'
[q[qmake[4]: *** [check-am] Error 2
make[4]: Leaving directory `/tmp/nix-build-coreutils-8.21.drv-1/coreutils-8.21/gnulib-tests'
[q[qmake[3]: *** [check-recursive] Error 1
make[3]: Leaving directory `/tmp/nix-build-coreutils-8.21.drv-1/coreutils-8.21/gnulib-tests'
[q[qmake[2]: *** [check] Error 2
make[2]: Leaving directory `/tmp/nix-build-coreutils-8.21.drv-1/coreutils-8.21/gnulib-tests'
[q[qmake[1]: *** [check-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-coreutils-8.21.drv-1/coreutils-8.21'
[q[qmake: *** [check] Error 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2387
