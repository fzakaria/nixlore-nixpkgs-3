From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple packages fail to build due to tests using locks
Date: Mon, 04 Sep 2017 14:49:10 +0000
Message-ID: <28974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28974
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`libidn` includes a test: `test-lock` that never finishes.
`libunistring` includes a similar test `lt-test-lock` that behaves the same.

If a maximum build time is enforced or if these tests are killed manually, installation errors due to a test-suite failure.

This happens on a CentOS system running nix on a custom root (`/share/nix`) directory.
Compilation happens on `/dev/shm` while `/share/nix` lives in an NFS based filesystem.
Installation is performed by nix-daemon. The entire setup has no root access.

### Some output from nix-env:
```
...
=================================================
   GNU Libidn 1.33: lib/gltests/test-suite.log
=================================================

# TOTAL: 34
# PASS:  33
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test-lock
===============

Starting test_lock ... OK
Starting test_rwlock ...
============================================================================
Testsuite summary for GNU Libidn 1.33
============================================================================
# TOTAL: 34
# PASS:  33
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See lib/gltests/test-suite.log
Please report to bug-libidn@gnu.org
============================================================================
make[5]: *** [Makefile:2125: test-suite.log] Error 1
make[5]: Leaving directory '/dev/shm/nix-build-libidn-1.33.drv-0/libidn-1.33/lib/gltests'
make[4]: *** [Makefile:2233: check-TESTS] Error 2
make[4]: Leaving directory '/dev/shm/nix-build-libidn-1.33.drv-0/libidn-1.33/lib/gltests'
make[3]: *** [Makefile:2560: check-am] Error 2
make[3]: Leaving directory '/dev/shm/nix-build-libidn-1.33.drv-0/libidn-1.33/lib/gltests'
make[2]: *** [Makefile:2017: check-recursive] Error 1
make[2]: Leaving directory '/dev/shm/nix-build-libidn-1.33.drv-0/libidn-1.33/lib/gltests'
make[1]: *** [Makefile:2562: check] Error 2
make[1]: Leaving directory '/dev/shm/nix-build-libidn-1.33.drv-0/libidn-1.33/lib/gltests'
make: *** [Makefile:1333: check-recursive] Error 1
```

### Steps to reproduce
Build any package that depends on libidn

## Technical details

* System: CentOS release 6.5 - 2.6.32-431.11.2.el6.x86_64
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "17.09pre-git"
* Sandboxing enabled: No (running on non-nixos without root access)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28974
