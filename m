From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build error for llvm_5 on NixOS (unstable)
Date: Wed, 03 Jan 2018 07:38:29 +0000
Message-ID: <33369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33369
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am using NixOS (unstable) and I tried adding `llvm_5` to my `environment.systemPackages`, but there were two issues:

1. It downloaded and compiled `llvm_5` from source. Shouldn't it be downloading a pre-compiled binary instead?

2. I got this build error:

   ```
   [100%] Running all regression tests
   /nix/store/hr461qqci171p6k53wwz52ifyp2h9g9l-python-2.7.14/bin/python2.7 /tmp/nix-build-llvm-5.0.0.drv-0/llvm/utils/lit/lit.py -sv --param llvm_site_config=/tmp/nix-build-llvm-5.0.0.drv-0/llvm/build/test/lit.site.cfg --param llvm_unit_site_config=/tmp/nix-build-llvm-5.0.0.drv-0/llvm/build/test/Unit/lit.site.cfg /tmp/nix-build-llvm-5.0.0.drv-0/llvm/build/test
   -- Testing: 21404 tests, 8 threads --
   Testing: 0 .. 10.. 20.. 30.. 40.. 50.. 60.. 70.. 80.. 90.
   FAIL: LLVM :: tools/llvm-ar/empty-uid-gid.test (20968 of 21404)
   ******************** TEST 'LLVM :: tools/llvm-ar/empty-uid-gid.test' FAILED ********************
   Script:
   --
   /tmp/nix-build-llvm-5.0.0.drv-0/llvm/build/./bin/llvm-ar tv /tmp/nix-build-llvm-5.0.0.drv-0/llvm/test/tools/llvm-ar/Inputs/msvc-import.lib | /tmp/nix-build-llvm-5.0.0.drv-0/llvm/build/./bin/FileCheck /tmp/nix-build-llvm-5.0.0.drv-0/llvm/test/tools/llvm-ar/empty-uid-gid.test
   --
   Exit Code: 1

   Command Output (stderr):
   --
   /tmp/nix-build-llvm-5.0.0.drv-0/llvm/test/tools/llvm-ar/empty-uid-gid.test:3:8: error: expected string not found in input
   CHECK: --------- 0/0 0 1970-01-01 {{[0-9:.]+}} library.dll
          ^
   <stdin>:1:1: note: scanning from here
   --------- 0/0 0 1969-12-31 22:00:00.000000000 library.dll
   ^

   --

   ********************
   Testing: 0 .. 10.. 20.. 30.. 40.. 50.. 60.. 70.. 80.. 90.. 
   Testing Time: 227.29s
   ********************
   Failing Tests (1):
       LLVM :: tools/llvm-ar/empty-uid-gid.test

     Expected Passes    : 20587
     Expected Failures  : 131
     Unsupported Tests  : 685
     Unexpected Failures: 1
   make[3]: *** [CMakeFiles/check-all.dir/build.make:58: CMakeFiles/check-all] Error 1
   make[3]: Leaving directory '/tmp/nix-build-llvm-5.0.0.drv-0/llvm/build'
   make[2]: *** [CMakeFiles/Makefile2:158: CMakeFiles/check-all.dir/all] Error 2
   make[2]: Leaving directory '/tmp/nix-build-llvm-5.0.0.drv-0/llvm/build'
   make[1]: *** [CMakeFiles/Makefile2:165: CMakeFiles/check-all.dir/rule] Error 2
   make[1]: Leaving directory '/tmp/nix-build-llvm-5.0.0.drv-0/llvm/build'
   make: *** [Makefile:199: check-all] Error 2
   builder for ‘/nix/store/56agivwlq78dchv2kkyqpjzv7rqzfvyg-llvm-5.0.0.drv’ failed with exit code 2
   cannot build derivation ‘/nix/store/k2na18wg9g5fzfmshwkzy8d3mcfywafh-system-path.drv’: 1 dependencies couldn't be built
   cannot build derivation ‘/nix/store/0dl1y62h86v2md0cjcv8mmj2rd7y3f6g-nixos-system-nixos-18.03pre123588.ade98dc442e.drv’: 1 dependencies couldn't be built
   error: build of ‘/nix/store/0dl1y62h86v2md0cjcv8mmj2rd7y3f6g-nixos-system-nixos-18.03pre123588.ade98dc442e.drv’ failed
   ```
   It looks like a really simple and harmless error, but it's preventing me from using `llvm_5`

   P.S. My timezone is GMT-1000, which might be related to this.

### Steps to reproduce

1. Add `llvm_5` to `environment.systemPackages` in `configuration.nix`

2. Run `nixos-rebuild switch`

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.70, NixOS, 18.03pre123130.1bc288591ea (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre123588.ade98dc442e"`
 - channels(pauan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33369
