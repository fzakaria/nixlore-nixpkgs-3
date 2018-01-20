From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb/lldb_5 does not build anymore
Date: Sat, 20 Jan 2018 19:57:07 +0000
Message-ID: <34087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34087
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to build a system with `lldb_5` in systemPackages list fails with the following error:

```
unpacking source archive /nix/store/0rri3cjn0jfrqdny57fg54mjd4dp0c0n-lldb-5.0.1.src.tar.xz
100  6952  100  6952    0     0   6952      0  0:00:01 --:--:--  0:00:01 12709

source root is lldb-5.0.1.src
setting SOURCE_DATE_EPOCH to timestamp 1511796158 of file lldb-5.0.1.src/unittests/tools/lldb-server/tests/MessageObjects.cpp
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/b0h77dlgbgxq0c53jhjxp7fgdp5vr7wn-lldb-5.0.1/include -DCMAKE_INSTALL_LIBDIR=/nix/store/b0h77dlgbgxq0c53jhjxp7fgdp5vr7wn-lldb-5.0.1/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/b0h77dlgbgxq0c53jhjxp7fgdp5vr7wn-lldb-5.0.1/lib -DCMAKE_INSTALL_PREFIX=/nix/store/b0h77dlgbgxq0c53jhjxp7fgdp5vr7wn-lldb-5.0.1 -DLLDB_CODESIGN_IDENTITY= 
-- The C compiler identification is GNU 6.4.0
-- The CXX compiler identification is GNU 6.4.0
-- Check for working C compiler: /nix/store/6s3dl13ingr21z93dy6zxcc652wdlcrh-gcc-wrapper-6.4.0/bin/gcc
-- Check for working C compiler: /nix/store/6s3dl13ingr21z93dy6zxcc652wdlcrh-gcc-wrapper-6.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/6s3dl13ingr21z93dy6zxcc652wdlcrh-gcc-wrapper-6.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/6s3dl13ingr21z93dy6zxcc652wdlcrh-gcc-wrapper-6.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found LLVM_CONFIG as /nix/store/vj00y007jsq4l7z69hml84x2njmfh88x-llvm-5.0.1/bin/llvm-config
-- Linker detection: GNU ld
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
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB - Success
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
-- Performing Test LLVM_HAS_ATOMICS
-- Performing Test LLVM_HAS_ATOMICS - Success
-- Found PythonInterp: 
CMake Error at /nix/store/5zvimsqh3dwbdmb0sar2r674i14vf4zg-clang-5.0.1/lib/cmake/clang/ClangTargets.cmake:447 (message):
  The imported target "libclang" references the file

     "/nix/store/5zvimsqh3dwbdmb0sar2r674i14vf4zg-clang-5.0.1/lib/libclang.so.5.0"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/5zvimsqh3dwbdmb0sar2r674i14vf4zg-clang-5.0.1/lib/cmake/clang/ClangTargets.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/5zvimsqh3dwbdmb0sar2r674i14vf4zg-clang-5.0.1/lib/cmake/clang/ClangConfig.cmake:18 (include)
  cmake/modules/LLDBStandalone.cmake:108 (include)
  CMakeLists.txt:10 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-lldb-5.0.1.drv-0/lldb-5.0.1.src/build/CMakeFiles/CMakeOutput.log".
builder for ‘/nix/store/8n967hqzd60qlhr46a8s8sz4xwy6ws4y-lldb-5.0.1.drv’ failed with exit code 1
```

### Steps to reproduce

Put `lldb` or `lldb_5` into systemPackages list and run `sudo nixos-rebuild --upgrade`.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.12, NixOS, 18.03pre125903.6428287fcbe (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre125903.6428287fcbe"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Channel used is `nixos https://nixos.org/channels/nixos-unstable-small`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34087
