From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scotch: propagate build inputs
Date: Thu, 31 Dec 2026 03:41:03 +0000
Message-ID: <609699.patch.5331e8446259@nixpkgs.nixlore.dev>
In-Reply-To: <609699@nixpkgs.nixlore.dev>
References: <609699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609699/commits/5331e84462597d3f89ae6e66ba3937bd9a4c6752
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix passthru.tests.cmake-config:
```
CMake Error at /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find ZLIB (missing: ZLIB_LIBRARY ZLIB_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindZLIB.cmake:242 (find_package_handle_standard_args)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/CMakeFindDependencyMacro.cmake:93 (find_package)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/CMakeFindDependencyMacro.cmake:125 (__find_dependency_common)
  /nix/store/f6i4i3gbzx04s99cigs157nj6f9svnka-scotch-7.0.19-dev/lib/cmake/scotch/SCOTCHConfig.cmake:138 (find_dependency)
  CMakeLists.txt:4 (find_package)
```

and

```
CMake Error at /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find LibLZMA (missing: LIBLZMA_LIBRARY LIBLZMA_INCLUDE_DIR
  LIBLZMA_HAS_AUTO_DECODER LIBLZMA_HAS_EASY_ENCODER LIBLZMA_HAS_LZMA_PRESET)
Call Stack (most recent call first):
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindLibLZMA.cmake:162 (find_package_handle_standard_args)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/CMakeFindDependencyMacro.cmake:93 (find_package)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/CMakeFindDependencyMacro.cmake:125 (__find_dependency_common)
  /nix/store/9k9j2pb2bf1f9b1kiiii58s7r8fjirl1-scotch-7.0.19-dev/lib/cmake/scotch/SCOTCHConfig.cmake:143 (find_dependency)
  CMakeLists.txt:4 (find_package)
```

and

```
CMake Error at /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find BZip2 (missing: BZIP2_LIBRARIES BZIP2_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindBZip2.cmake:132 (find_package_handle_standard_args)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/CMakeFindDependencyMacro.cmake:93 (find_package)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/CMakeFindDependencyMacro.cmake:125 (__find_dependency_common)
  /nix/store/rdzrizlslyny63qdskd3xirj9p1gkqng-scotch-7.0.19-dev/lib/cmake/scotch/SCOTCHConfig.cmake:149 (find_dependency)
  CMakeLists.txt:4 (find_package)
```
---
 pkgs/by-name/sc/scotch/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index 622387e8d307..efe3d72c7d6c 100644
--- a/pkgs/by-name/sc/scotch/package.nix
+++ b/pkgs/by-name/sc/scotch/package.nix
@@ -50,13 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
     flex
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     bzip2
     xz
     zlib
-  ];
-
-  propagatedBuildInputs = lib.optionals withPtScotch [
+  ]
+  ++ lib.optionals withPtScotch [
     mpi
   ];
 
