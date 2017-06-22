From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] v8_3_16_14: fix OS X build by passing deployment version
Date: Thu, 22 Jun 2017 19:26:05 +0000
Message-ID: <26772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26772
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this, `nix-build -A v8_3_16_14` failed with a linking error
  ... was built for newer OSX version (10.10) than being linked (10.5)
since build/standalone.gypi sets
  'mac_deployment_target%': '10.5'

This fixes the build to set the GYP mac deployment target to the nix
default as set in pkgs/stdenv/darwin/default.nix.

###### Motivation for this change

v8_3_16_4 was failing to build for me:
```
$ git show
commit 3d52203ab2a2aa31df8ae52efda3b14e75628a57
Author: Joachim Schiele <js@lastlog.de>
Date:   Thu Jun 22 11:50:09 2017 +0200
...
```
```
$ uname -a
Darwin aaaa.local 16.6.0 Darwin Kernel Version 16.6.0: Fri Apr 14 16:21:16 PDT 2017; root:xnu-3789.60.24~6/RELEASE_X86_64 x86_64
```
```
$ nix-build -p v8_3_16_14
...
ld: warning: object file (/nix/store/b70ipgiymp029ggj40hmywg6wswcgrx8-clang-4.0.0/bin/../lib/clang/4.0.0/lib/darwin/libclang_rt.osx.a(gcc_personality_v0.c.o)) was built for newer OSX version (10.10) than being linked (10.5)
Undefined symbols for architecture x86_64:
  "__Unwind_GetIP", referenced from:
      ___gcc_personality_v0 in libclang_rt.osx.a(gcc_personality_v0.c.o)
  "__Unwind_GetLanguageSpecificData", referenced from:
      ___gcc_personality_v0 in libclang_rt.osx.a(gcc_personality_v0.c.o)
  "__Unwind_GetRegionStart", referenced from:
      ___gcc_personality_v0 in libclang_rt.osx.a(gcc_personality_v0.c.o)
  "__Unwind_SetGR", referenced from:
      ___gcc_personality_v0 in libclang_rt.osx.a(gcc_personality_v0.c.o)
  "__Unwind_SetIP", referenced from:
      ___gcc_personality_v0 in libclang_rt.osx.a(gcc_personality_v0.c.o)
ld: symbol(s) not found for architecture x86_64
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [tools/gyp/v8.target.mk:162: /private/var/folders/rs/k3cmq1b12238c_kx1xg1pndw0000gn/T/nix-build-v8-3.16.14.11.drv-0/v8-3.16.14.11/out/Release/libv8.dylib] Error 1
```
###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26772
base-commit: 2da82a1d19ce47c9c23cd2832cdbab6e297b97c9
