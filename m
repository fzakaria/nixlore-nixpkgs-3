From: "yotann" <yotann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcre doesn't build with PaX
Date: Wed, 12 Oct 2016 01:06:33 +0000
Message-ID: <19468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19468
X-GitHub-Login: yotann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `pcre` is built on a system with PaX enabled, the build fails in the `make check` step. It appears `make check` builds a couple of executables to test the JIT, but they fail to run because they don't have PaX exceptions.
### Steps to reproduce
- Be on any system with PaX enabled
- Run `nix-build '<nixpkgs>' -A pcre` without using a cached copy of `pcre`
## Technical details
- System: NixOS 17.03pre92039.adfcc2d; also occurs on Arch Linux
- Nix version: 1.11.4
- Nixpkgs version: 17.03pre92039.adfcc2d; also occurs with master
### dmesg
```
[ 1131.778500] grsec: denied RWX mmap of <anonymous mapping> by /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcre_jit_test[lt-pcre_jit_tes:6400] uid/euid:30001/30001 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:6399] uid/euid:30001/30001 gid/egid:30000/30000
[ 1131.789606] lt-pcre_jit_tes[6400]: segfault at 28 ip 000003b08de71008 sp 000003f9f9da4310 error 4 in libc-2.24.so[3b08ddfa000+195000]
[ 1131.789626] grsec: Segmentation fault occurred at 0000000000000028 in /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcre_jit_test[lt-pcre_jit_tes:6400] uid/euid:30001/30001 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:6399] uid/euid:30001/30001 gid/egid:30000/30000
[ 1131.797761] grsec: denied resource overstep by requesting 4096 for RLIMIT_CORE against limit 0 for /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcre_jit_test[lt-pcre_jit_tes:6400] uid/euid:30001/30001 gid/egid:30000/30000, parent /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash[bash:6399] uid/euid:30001/30001 gid/egid:30000/30000
[ 1132.248233] grsec: denied RWX mmap of <anonymous mapping> by /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcretest[lt-pcretest:6606] uid/euid:30001/30001 gid/egid:30000/30000, parent /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/RunTest[RunTest:6441] uid/euid:30001/30001 gid/egid:30000/30000
[ 1132.261474] grsec: denied RWX mmap of <anonymous mapping> by /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcretest[lt-pcretest:6606] uid/euid:30001/30001 gid/egid:30000/30000, parent /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/RunTest[RunTest:6441] uid/euid:30001/30001 gid/egid:30000/30000
[ 1132.279115] grsec: denied RWX mmap of <anonymous mapping> by /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcretest[lt-pcretest:6606] uid/euid:30001/30001 gid/egid:30000/30000, parent /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/RunTest[RunTest:6441] uid/euid:30001/30001 gid/egid:30000/30000
[ 1132.287154] grsec: denied RWX mmap of <anonymous mapping> by /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/.libs/lt-pcretest[lt-pcretest:6606] uid/euid:30001/30001 gid/egid:30000/30000, parent /tmp/nix-build-pcre-8.38.drv-0/pcre-8.38/RunTest[RunTest:6441] uid/euid:30001/30001 gid/egid:30000/30000
[ 1132.295109] grsec: more alerts, logging disabled for 10 seconds
```
### Partial build output
```
make  check-TESTS
make[2]: Entering directory '/tmp/nix-build-pcre-8.38.drv-0/pcre-8.38'
make[3]: Entering directory '/tmp/nix-build-pcre-8.38.drv-0/pcre-8.38'
./test-driver: line 107:  5022 Segmentation fault      "$@" > $log_file 2>&1
FAIL: pcre_jit_test
FAIL: RunTest
PASS: RunGrepTest

...(output omitted)...

Test 12: JIT-specific features (when JIT is available)
--- ./testdata/testoutput12 2015-09-02 08:53:57.000000000 +0000
+++ testtry 2016-10-12 01:00:05.074522100 +0000
@@ -9,7 +9,7 @@
 Need char = 'c'
 Subject length lower bound = 3
 No starting char list
-JIT study was successful
+JIT study was not successful

...(output omitted)...

Makefile:2718: recipe for target 'check-TESTS' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19468
