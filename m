From: "gdonval" <gdonval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libsigsegv-2.11 tests fail / cannot compile nix default environment
Date: Tue, 22 Aug 2017 11:57:33 +0000
Message-ID: <28464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28464
X-GitHub-Login: gdonval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am currently evaluating what Nix could bring to our high performance computing environment. It is an ancient environment without root access (see Technical details). There is no known problem between Libsigsegv-2.11 and the kernel I am forced to use (2.6.32 with latest security patches). This is a major problem as libsigsegv-2.11 is required to bootstrap nix.

Libsigsegv-2.11 tests fail with:

```raw
PASS: sigsegv1
checking for bison... bison -y
checking for bison... bison
checking for gm4... PASS: sigsegv2
no
checking for gnum4... no
checking for m4... m4
checking for flex... no
checking for lex... no
no
checking for flex... no
checking for makeinfo... checking for getloadavg... no
PASS: sigsegv3
/tmp/nix-build-binutils-2.28.drv-0/binutils-2.28/missing: line 81: makeinfo: command not found
checking for expect... no
checking for runtest... no
checking for ar... (cached) ar
checking for x86_64-unknown-linux-gnu-ar... (cached) ar
checking for as... (cached) as
checking for x86_64-unknown-linux-gnu-as... (cached) as
checking for x86_64-unknown-linux-gnu-dlltool... no
checking for dlltool... ../build-aux/test-driver: line 107: 38162 Bus error               "$@" > $log_file 2>&1
no
FAIL: stackoverflow1
checking for ld... (cached) ld
checking for x86_64-unknown-linux-gnu-ld... (cached) ld
yes
checking for x86_64-unknown-linux-gnu-lipo... yes
checking if gcc accepts -Wextra... no
checking for lipo... no
checking for nm... (cached) nm
checking for x86_64-unknown-linux-gnu-nm... (cached) nm
checking for ranlib... (cached) ranlib
checking for x86_64-unknown-linux-gnu-ranlib... (cached) ranlib
checking for strip... (cached) strip
checking for x86_64-unknown-linux-gnu-strip... (cached) strip
checking for x86_64-unknown-linux-gnu-windres... no
checking for windres... checking for string.h... no
checking for x86_64-unknown-linux-gnu-windmc... ../build-aux/test-driver: line 107: 38191 Bus error               "$@" > $log_file 2>&1
FAIL: stackoverflow2
no
checking for windmc... yes
checking sys/ioctl.h presence... no
checking for objcopy... (cached) objcopy
checking for x86_64-unknown-linux-gnu-objcopy... (cached) objcopy
checking for x86_64-unknown-linux-gnu-objdump... no
checking for objdump... objdump
checking for x86_64-unknown-linux-gnu-readelf... no
checking for readelf... readelf
checking for cc... cc
checking for c++... c++
checking for gcc... gcc
checking for gcj... no
checking for gfortran... no
checking for gccgo... yes
no
checking for features.h... yes
checking for sys/ioctl.h... yes
yes
checking if gcc accepts -Wvla... ============================
   : tests/test-suite.log
============================

# TOTAL: 5
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: stackoverflow1
====================

FAIL stackoverflow1 (exit status: 135)

FAIL: stackoverflow2
====================

FAIL stackoverflow2 (exit status: 135)

============================================================================
Testsuite summary for 
============================================================================
# TOTAL: 5
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log
============================================================================
Makefile:727: recipe for target 'test-suite.log' failed
make[3]: *** [test-suite.log] Error 1
make[3]: Leaving directory '/tmp/nix-build-libsigsegv-2.11.drv-0/libsigsegv-2.11/tests'
Makefile:833: recipe for target 'check-TESTS' failed
make[2]: *** [check-TESTS] Error 2
make[2]: Leaving directory '/tmp/nix-build-libsigsegv-2.11.drv-0/libsigsegv-2.11/tests'
Makefile:962: recipe for target 'check-am' failed
make[1]: *** [check-am] Error 2
make[1]: Leaving directory '/tmp/nix-build-libsigsegv-2.11.drv-0/libsigsegv-2.11/tests'
Makefile:426: recipe for target 'check-recursive' failed
make: *** [check-recursive] Error 1
```


### Steps to reproduce

* Install `nix` from source with a custom prefix: `/home/user/nix`.
* Setup repos: 
  ```
  $ source .../nix.sh
  $ nix-channel --remove nixpkgs 
  $ nix-channel --add https://nixos.org/channels/nixos-unstable
  $ nix-channel --update
  ```
* Install `bash`: 
  ```
  $ nix-env -i bash
  ```
* Bug...

## Technical details

* System:
  ```raw
  LSB Version:	:base-4.0-amd64:base-4.0-noarch:core-4.0-amd64:core-4.0-noarch:graphics-4.0-
  amd64:graphics-4.0-noarch:printing-4.0-amd64:printing-4.0-noarch
  Distributor ID:	Scientific
  Description:	Scientific Linux release 6.9 (Carbon)
  Release:	6.9
  Codename:	Carbon
  ```
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: nixos-unstable
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28464
