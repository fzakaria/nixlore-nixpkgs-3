From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang 3.6 build fails during configuration when using gcc 5.1 stdenv
Date: Thu, 07 May 2015 03:05:24 +0000
Message-ID: <7737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7737
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-unstable, the package `llvmPackages.clang-unwrapped.override { stdenv = overrideCC stdenv gcc51; }` (which is desirable because building with the default stdenv, which uses gcc 4.8, makes it impossible to use clang to compile C++14 code) fails to build with the following output:

```

building path(s) ‘/nix/store/nch6rcgl79a1kzjwlrg00ppsbbwjxa83-clang-3.6.0’
unpacking sources
unpacking source archive /nix/store/bb4xjd3fzfgiar0v9qh0r5xr33s35flb-cfe-3.6.0.src.tar.xz
unpacking source archive /nix/store/5srg1dpwxqrahq67mn85fvglb3ljxmdv-clang-tools-extra-3.6.0.src.tar.xz
patching sources
applying patch /nix/store/4lmk3i6d1q33m1k552lggx37mfamidf3-purity.patch
patching file lib/Driver/Tools.cpp
Hunk #1 succeeded at 7478 (offset 123 lines).
applying patch /nix/store/71630mds4chdmbj0v4fxq43zlzcdk5yd-cmake-exports.patch
patching file CMakeLists.txt
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_PREFIX=/nix/store/nch6rcgl79a1kzjwlrg00ppsbbwjxa83-clang-3.6.0 -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_FLAGS=-std=c++11 -DGCC_INSTALL_PREFIX=/nix/store/7jdpyxjdvc0dfs77qvhsslswlhmyd43g-gcc-5.1.0 -DC_INCLUDE_DIRS=/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/include 
-- The C compiler identification is GNU 5.1.0
-- The CXX compiler identification is GNU 5.1.0
-- Check for working C compiler: /nix/store/w6j418km3zk7rrgh3kwxjfwj9qjpn5p4-gcc-wrapper-5.1.0/bin/gcc
-- Check for working C compiler: /nix/store/w6j418km3zk7rrgh3kwxjfwj9qjpn5p4-gcc-wrapper-5.1.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working CXX compiler: /nix/store/w6j418km3zk7rrgh3kwxjfwj9qjpn5p4-gcc-wrapper-5.1.0/bin/g++
-- Check for working CXX compiler: /nix/store/w6j418km3zk7rrgh3kwxjfwj9qjpn5p4-gcc-wrapper-5.1.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Found LLVM_CONFIG as /nix/store/vbqhsp8dypi2vif4la84gn46kq2197qa-llvm-3.6.0/bin/llvm-config
-- Performing Test C_SUPPORTS_FPIC
-- Performing Test C_SUPPORTS_FPIC - Success
-- Performing Test CXX_SUPPORTS_FPIC
-- Performing Test CXX_SUPPORTS_FPIC - Success
-- Building with -fPIC
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG - Success
-- Performing Test C_SUPPORTS_WERROR_DATE_TIME
-- Performing Test C_SUPPORTS_WERROR_DATE_TIME - Success
-- Performing Test CXX_SUPPORTS_WERROR_DATE_TIME
-- Performing Test CXX_SUPPORTS_WERROR_DATE_TIME - Success
-- Performing Test CXX_SUPPORTS_CXX11
-- Performing Test CXX_SUPPORTS_CXX11 - Success
-- Performing Test C_SUPPORTS_FNO_FUNCTION_SECTIONS
-- Performing Test C_SUPPORTS_FNO_FUNCTION_SECTIONS - Success
-- Performing Test C_SUPPORTS_FFUNCTION_SECTIONS
-- Performing Test C_SUPPORTS_FFUNCTION_SECTIONS - Success
-- Performing Test CXX_SUPPORTS_FFUNCTION_SECTIONS
-- Performing Test CXX_SUPPORTS_FFUNCTION_SECTIONS - Success
-- Performing Test C_SUPPORTS_FDATA_SECTIONS
-- Performing Test C_SUPPORTS_FDATA_SECTIONS - Success
-- Performing Test CXX_SUPPORTS_FDATA_SECTIONS
-- Performing Test CXX_SUPPORTS_FDATA_SECTIONS - Success
CMake Error at /nix/store/vbqhsp8dypi2vif4la84gn46kq2197qa-llvm-3.6.0/share/llvm/cmake/AddLLVM.cmake:312 (add_library):
  add_library cannot create target "gtest" because an imported target with
  the same name already exists.
Call Stack (most recent call first):
  /nix/store/vbqhsp8dypi2vif4la84gn46kq2197qa-llvm-3.6.0/share/llvm/cmake/AddLLVM.cmake:399 (llvm_add_library)
  /tmp/nix-build-llvm-3.6.0.drv-0/llvm/utils/unittest/CMakeLists.txt:41 (add_llvm_library)


CMake Error at /nix/store/vbqhsp8dypi2vif4la84gn46kq2197qa-llvm-3.6.0/share/llvm/cmake/AddLLVM.cmake:371 (target_link_libraries):
  Cannot specify link libraries for target "gtest" which is not built by this
  project.
Call Stack (most recent call first):
  /nix/store/vbqhsp8dypi2vif4la84gn46kq2197qa-llvm-3.6.0/share/llvm/cmake/AddLLVM.cmake:399 (llvm_add_library)
  /tmp/nix-build-llvm-3.6.0.drv-0/llvm/utils/unittest/CMakeLists.txt:41 (add_llvm_library)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-clang-3.6.0.drv-1/clang/build/CMakeFiles/CMakeOutput.log".
builder for ‘/nix/store/00klaxn0qq20lwbyzdlhbfyj8hhx2dj7-clang-3.6.0.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7737
