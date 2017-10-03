From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ISPC devel leads to failed build
Date: Tue, 03 Oct 2017 21:11:09 +0000
Message-ID: <29979.c333979864@nixpkgs.nixlore.dev>
In-Reply-To: <29979@nixpkgs.nixlore.dev>
References: <29979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29979#issuecomment-333979864
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poking at this (see [this commit/branch](https://github.com/dtzWill/nixpkgs/commit/51b2f4ee52514cc784836a2e0d603e2cf6874a39)), here's what I'm seeing when updating the LLVM version of ISPC without updating ispc itself:

```unpacking sources
unpacking source archive /nix/store/lhagy113ffcryhk3n6ikdha9lyic9ax3-ispc-v1.9.1-src
source root is ispc-v1.9.1-src
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/flb9ar1xdd13c606aa4my9miy3iv4vyk-bash-4.4-p12/bin/bash CXX=/nix/store/6ph6yzj72lz1gmj9bdq5ngqkqqqf9s4c-clang-wrapper-4.0.1/bin/clang++ CLANG=/nix/store/6ph6yzj72lz1gmj9bdq5ngqkqqqf9s4c-clang-wrapper-4.0.1/bin/clang CLANG_INCLUDE=/nix/store/24fm4ib7rgphz5w96hrmn251vlb4ni6q-clang-4.0.1/include
ldconfig: Can't open cache file /nix/store/zpg78y1mf0di6127q6r51kgx2q8cxsvv-glibc-2.25-49/etc/ld.so.cache
: No such file or directory
 ============================== !!! WARNING !!! =============================== 
 Location of LLVM files in your PATH is different than path in LLVM_HOME 
 variable (or LLVM_HOME is not set). The most likely this means that you are 
 using default LLVM installation on your system, which is very bad sign. 
 Note, that ISPC uses LLVM optimizer and is highly dependent on it. We recommend 
 using *patched* version of LLVM 3.8. Patches are availible in 
 llvm_patches folder. You can build LLVM manually, or run our scripts, which 
 will do all the work for you. Do the following: 
 1. Create a folder, where LLVM will reside and set LLVM_HOME variable to its 
   path. 
 2. Set ISPC_HOME variable to your ISPC location (probably current folder). 3. Run alloy.py tool to checkout and build LLVM: 
   alloy.py -b --version=3.8 
 4. Add $LLVM_HOME/bin-3.8/bin path to your PATH. 
 ==============================================================================
Updating dependencies
In file included from ast.cpp:40:
In file included from ./ast.h:41:
In file included from ./ispc.h:41:
./ispc_version.h:67:2: error: "Unhandled LLVM version"
#error "Unhandled LLVM version"
 ^
In file included from ast.cpp:40:
In file included from ./ast.h:41:
./ispc.h:44:2: error: "Only LLVM 3.2, 3.3, 3.4, 3.5, 3.6, 3.7, 3.8 and 3.9 development branch are supported"
#error "Only LLVM 3.2, 3.3, 3.4, 3.5, 3.6, 3.7, 3.8 and 3.9 development branch are supported"
 ^
2 errors generated.
Using LLVM 4.0.1 from /nix/store/i6srh22283wdhiphyahqw3kskrwp89rc-llvm-4.0.1-lib/lib
Using compiler to build: clang version 4.0.1 (tags/RELEASE_401/final)
Creating objs/ directory
Compiling ast.cpp
In file included from ast.cpp:40:
In file included from ./ast.h:41:
In file included from ./ispc.h:41:
./ispc_version.h:67:2: error: "Unhandled LLVM version"
#error "Unhandled LLVM version"
 ^
In file included from ast.cpp:40:
In file included from ./ast.h:41:
./ispc.h:44:2: error: "Only LLVM 3.2, 3.3, 3.4, 3.5, 3.6, 3.7, 3.8 and 3.9 development branch are supported"
#error "Only LLVM 3.2, 3.3, 3.4, 3.5, 3.6, 3.7, 3.8 and 3.9 development branch are supported"
 ^
2 errors generated.
make: *** [Makefile:287: objs/ast.o] Error 1
```

Which I think is the answer for why the ISPC version was updated as well.

This doesn't resolve your issue but hopefully sheds some light on the situation!
