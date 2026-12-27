From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lldb (aarch64-darwin)
Date: Sun, 27 Dec 2026 17:42:13 +0000
Message-ID: <608145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608145
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Likely an easy fix, will look into it.

```console
$ nix build github:nixos/nixpkgs/8a6d559279454df4e22d7fb930d542ac40dc6245#lldb
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358255468

### Relevant log output

```console
[1345/1352] Linking CXX executable bin/lldb
FAILED: [code=1] bin/lldb 
: && /nix/store/xr7kk6m6rcr8fk9fdmrfvx6yh7ak8pyy-clang-wrapper-23.1.7/bin/clang++ -fPIC -fvisibility-inlines-hidden -Werror=date-time -Werror=unguarded-availability-new -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wimplicit-fallthrough -Wcovered-switch-default -Wno-noexcept-type -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wsuggest-override -Wstring-conversion -Wno-pass-failed -Wmisleading-indentation -Wctad-maybe-unsupported -fdiagnostics-color -Xclang -fno-pch-timestamp -Wno-unknown-pragmas -Wno-strict-aliasing -Wno-vla-extension -O3 -DNDEBUG -arch arm64 -isysroot /nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -Wl,-search_paths_first -Wl,-headerpad_max_install_names  -Wl,-sectcreate,__TEXT,__info_plist,/nix/var/nix/builds/nix-90166-2615104679/lldb-src-23.1.7/lldb/build/tools/driver/lldb-Info.plist  -Wl,-dead_strip -Wl,-no_warn_duplicate_libraries tools/driver/CMakeFiles/lldb.dir/Driver.cpp.o tools/driver/CMakeFiles/lldb.dir/Platform.cpp.o -o bin/lldb  -Wl,-rpath,/nix/store/5zl8f7gsm0cambci9gj0l1i3ncwqxq8q-llvm-23.1.7-lib/lib  lib/liblldb.23.1.7.dylib  lib/liblldbHost.a  lib/liblldbUtility.a  /nix/store/xidashi9dg3jab45b4nz403mjzlnhi22-libxml2-2.15.4/lib/libxml2.dylib  /nix/store/ha3hrxm89zyriinz9hrj17vgh10sy2bs-libedit-20260512-3.1/lib/libedit.dylib  lib/liblldbHostMacOSXObjCXX.a  -framework Foundation  -framework CoreFoundation  -framework CoreServices  /nix/store/7nsrlsmavjxabl0dzjvr3mxbb0pp9qg6-clang-23.1.7-lib/lib/libclang-cpp.23.1.dylib  /nix/store/5zl8f7gsm0cambci9gj0l1i3ncwqxq8q-llvm-23.1.7-lib/lib/libLLVM.23.1.dylib  -framework Security && cd /nix/var/nix/builds/nix-90166-2615104679/lldb-src-23.1.7/lldb/build/tools/driver && /nix/store/70zbadh4i500j1fwh0rjjbnlgmrbhnhf-cmake-4.5.1/bin/cmake -E env CODESIGN_ALLOCATE=/nix/store/nma4748307ikpc2kngb1g3s2wjlwchiz-cctools-binutils-darwin-1010.6/bin/codesign_allocate xcrun codesign -s - -f /nix/var/nix/builds/nix-90166-2615104679/lldb-src-23.1.7/lldb/build/bin/lldb
error: tool 'codesign' not found
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/r88gxcdviidyc9y0fgq4gnpfigl7z6bg-source`



### Notify maintainers

@RossComputerGuy
@alyssais
@Ericson2314
@emilazy
@peterwaller-arm
@rrbutani
@balsoft
@andir
@pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608145
