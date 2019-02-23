From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin: `cmake-boot` fails to build on `staging-next`
Date: Sat, 23 Feb 2019 14:18:58 +0000
Message-ID: <56244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56244
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Scanning dependencies of target OSXScriptLauncher
[ 83%] Building CXX object Source/CMakeFiles/OSXScriptLauncher.dir/CPack/OSXScriptLauncher.cxx.o
[ 83%] Linking CXX executable ../bin/OSXScriptLauncher
[ 83%] Built target OSXScriptLauncher
Scanning dependencies of target cmakexbuild
[ 83%] Building CXX object Source/CMakeFiles/cmakexbuild.dir/cmakexbuild.cxx.o
[ 83%] Linking CXX executable ../bin/cmakexbuild
ld: framework not found CoreServices
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Source/CMakeFiles/cmakexbuild.dir/build.make:96: bin/cmakexbuild] Error 1
make[1]: *** [CMakeFiles/Makefile2:2160: Source/CMakeFiles/cmakexbuild.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/62agbb042zndr5xy2iszq7mlhfwbr9g3-cmake-boot-3.13.4.drv' failed with exit code 2
```

https://hydra.nixos.org/build/89378303

Relevant `staging-next` PR https://github.com/NixOS/nixpkgs/pull/56200

cc @NixOS/darwin-maintainers 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56244
