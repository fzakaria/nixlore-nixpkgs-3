From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxx[abi]: use clang-override stdenv to build
Date: Tue, 24 Mar 2015 13:16:26 +0000
Message-ID: <6942.c85488948@nixpkgs.nixlore.dev>
In-Reply-To: <6942@nixpkgs.nixlore.dev>
References: <6942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6942#issuecomment-85488948
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's slightly different:

```
nix-build -A stdenv
these derivations will be built:
  /nix/store/jgcpz1n5c9zvl72504w1v3hn40505r58-libc++abi-3.6.0.drv
  /nix/store/r0flzl29lzx421yqh067hyikqvd97acq-libc++-3.6.0.drv
  /nix/store/z71pw1gv9c91kk5mgl476bgb9d94mxx1-cctools-port-862.drv
  /nix/store/ag07q8vvmgzfs3135z9r2kb3j32g2zx3-clang-wrapper-wrapper-3.6.0.drv
  /nix/store/yqaaxcjhcg7wfsraflz4n0byali1avrd-stdenv-darwin-boot-3.drv
building path(s) ‘/nix/store/r1k8bzljcpfk9af6v7wmhw1s8h972xjq-libc++abi-3.6.0’
unpacking sources
unpacking source archive /nix/store/ay21kc17akv991dsaac0i5j0jpvlc522-libcxxabi-3.6.0.src.tar.xz
source root is libcxxabi-3.6.0.src
unpacking source archive /nix/store/4cvrfp8dcqfcqk3w7nkxpbbw0r735yv0-libcxx-3.6.0.src.tar.xz
unpacking source archive /nix/store/kpka13b52vj6kcnwnq5dcglr874cff0g-llvm-3.6.0.src.tar.xz
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_PREFIX=/nix/store/r1k8bzljcpfk9af6v7wmhw1s8h972xjq-libc++abi-3.6.0 -DLLVM_PATH=/private/tmp/nix-build-libc++abi-3.6.0.drv-6/llvm-3.6.0.src -DLIBCXXABI_LIBCXX_INCLUDES=/private/tmp/nix-build-libc++abi-3.6.0.drv-6/libcxx-3.6.0.src/include 
CMake Error: CMake was unable to find a build program corresponding to "Unix Makefiles".  CMAKE_MAKE_PROGRAM is not set.  You probably need to select a different build tool.
CMake Error: Error required internal CMake variable not set, cmake may be not be built correctly.
Missing variable is:
CMAKE_C_COMPILER_ENV_VAR
CMake Error: Error required internal CMake variable not set, cmake may be not be built correctly.
Missing variable is:
CMAKE_C_COMPILER
CMake Error: Could not find cmake module file: /tmp/nix-build-libc++abi-3.6.0.drv-6/libcxxabi-3.6.0.src/build/CMakeFiles/3.2.1/CMakeCCompiler.cmake
CMake Error: Error required internal CMake variable not set, cmake may be not be built correctly.
Missing variable is:
CMAKE_CXX_COMPILER_ENV_VAR
CMake Error: Error required internal CMake variable not set, cmake may be not be built correctly.
Missing variable is:
CMAKE_CXX_COMPILER
CMake Error: Could not find cmake module file: /tmp/nix-build-libc++abi-3.6.0.drv-6/libcxxabi-3.6.0.src/build/CMakeFiles/3.2.1/CMakeCXXCompiler.cmake
CMake Error at CMakeLists.txt:8 (project):
  No CMAKE_C_COMPILER could be found.

  Tell CMake where to find the compiler by setting the CMake cache entry
  CMAKE_C_COMPILER to the full path to the compiler, or to the compiler name
  if it is in the PATH.


CMake Error at CMakeLists.txt:8 (project):
  No CMAKE_CXX_COMPILER could be found.

  Tell CMake where to find the compiler by setting the CMake cache entry
  CMAKE_CXX_COMPILER to the full path to the compiler, or to the compiler
  name if it is in the PATH.


CMake Error: CMAKE_C_COMPILER not set, after EnableLanguage
CMake Error: CMAKE_CXX_COMPILER not set, after EnableLanguage
-- Configuring incomplete, errors occurred!
builder for ‘/nix/store/jgcpz1n5c9zvl72504w1v3hn40505r58-libc++abi-3.6.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/z71pw1gv9c91kk5mgl476bgb9d94mxx1-cctools-port-862.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/r0flzl29lzx421yqh067hyikqvd97acq-libc++-3.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ag07q8vvmgzfs3135z9r2kb3j32g2zx3-clang-wrapper-wrapper-3.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/yqaaxcjhcg7wfsraflz4n0byali1avrd-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/yqaaxcjhcg7wfsraflz4n0byali1avrd-stdenv-darwin-boot-3.drv’ failed
```
