From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM runtime dependency library is not found when linking application
Date: Tue, 21 Feb 2017 13:31:11 +0000
Message-ID: <23042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23042
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When developing applications which uses the LLVM API, some LLVM runtime dependency libraries (`libtinfo.so` and `libz.so`) cannot be found at link time.

### Steps to reproduce

The [LLVM tutorial (chapter 3)](http://llvm.org/docs/tutorial/LangImpl03.html) provides a compiler for a _toy_ programming language. The source code is explained there and is available as [toy.cpp](https://github.com/llvm-mirror/llvm/blob/master/examples/Kaleidoscope/Chapter3/toy.cpp). It can be used to demonstrate the issue.

- Save [toy.cpp](https://raw.githubusercontent.com/llvm-mirror/llvm/master/examples/Kaleidoscope/Chapter3/toy.cpp) into a temporary working directory.

- Start a nix-shell that includes LLVM
```
$ nix-shell -p llvmPackages.llvm
```
- Compile it in a terminal with the command:
```
$ clang++ -g -O3 toy.cpp `llvm-config --cxxflags --ldflags --system-libs --libs core` -o toy
warning: unknown warning option '-Wno-maybe-uninitialized'; did you mean
      '-Wno-uninitialized'? [-Wunknown-warning-option]
1 warning generated.
/nix/store/j9rvd004agvnddh80nr9gw950kjzdj6m-binutils-2.27/bin/ld: cannot find -ltinfo
clang-3.9: error: linker command failed with exit code 1 (use -v to see invocation)
```
cc @lovek323  @raskin @viric

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.03pre101267.a9584c9 (Gorilla)`

* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.6`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"17.03pre101636.183eeb3"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23042
