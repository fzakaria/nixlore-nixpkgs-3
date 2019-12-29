From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 22:08:35 +0000
Message-ID: <75798.c569546226@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#issuecomment-569546226
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose a following change:
```diff
diff --git a/pkgs/development/web/woff2/brotli-dependencies.patch b/pkgs/development/web/woff2/brotli-dependencies.patch
deleted file mode 100644
index 0ac7b204da5..00000000000
--- a/pkgs/development/web/woff2/brotli-dependencies.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ecfbb83..da8ecf1 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -21,16 +21,6 @@ option(NOISY_LOGGING "Noisy logging" ON)
- # Version information
- set(WOFF2_VERSION 1.0.2)
- 
--# When building shared libraries it is important to set the correct rpath
--# See https://cmake.org/Wiki/CMake_RPATH_handling#Always_full_RPATH
--set(CMAKE_SKIP_BUILD_RPATH FALSE)
--set(CMAKE_BUILD_WITH_INSTALL_RPATH FALSE)
--set(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)
--list(FIND CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES "${CMAKE_INSTALL_LIBDIR}" isSystemDir)
--if ("${isSystemDir}" STREQUAL "-1")
--  set(CMAKE_INSTALL_RPATH "${CMAKE_INSTALL_LIBDIR}")
--endif()
--
- # Find Brotli dependencies
- set(CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
- find_package(BrotliDec)
-diff --git a/cmake/FindBrotliDec.cmake b/cmake/FindBrotliDec.cmake
-index abb06f4..a56d4b5 100644
---- a/cmake/FindBrotliDec.cmake
-+++ b/cmake/FindBrotliDec.cmake
-@@ -18,10 +18,10 @@ find_path(BROTLIDEC_INCLUDE_DIRS
-     HINTS ${PC_BROTLIDEC_INCLUDEDIR}
- )
- 
--find_library(BROTLIDEC_LIBRARIES
--    NAMES brotlidec
--    HINTS ${PC_BROTLIDEC_LIBDIR}
--)
-+if(NOT BUILD_SHARED_LIBS)
-+  set(_S "STATIC_")
-+endif()
-+set(BROTLIDEC_LIBRARIES ${PC_BROTLIDEC_${_S}LIBRARIES})
- 
- include(FindPackageHandleStandardArgs)
- find_package_handle_standard_args(BrotliDec
-diff --git a/cmake/FindBrotliEnc.cmake b/cmake/FindBrotliEnc.cmake
-index 4be347d..ae2546a 100644
---- a/cmake/FindBrotliEnc.cmake
-+++ b/cmake/FindBrotliEnc.cmake
-@@ -18,10 +18,10 @@ find_path(BROTLIENC_INCLUDE_DIRS
-     HINTS ${PC_BROTLIENC_INCLUDEDIR}
- )
- 
--find_library(BROTLIENC_LIBRARIES
--    NAMES brotlienc
--    HINTS ${PC_BROTLIENC_LIBDIR}
--)
-+if(NOT BUILD_SHARED_LIBS)
-+  set(_S "STATIC_")
-+endif()
-+set(BROTLIENC_LIBRARIES ${PC_BROTLIENC_${_S}LIBRARIES})
- 
- include(FindPackageHandleStandardArgs)
- find_package_handle_standard_args(BrotliEnc
diff --git a/pkgs/development/web/woff2/brotli-static.patch b/pkgs/development/web/woff2/brotli-static.patch
new file mode 100644
index 00000000000..4ed6d7e741a
--- /dev/null
+++ b/pkgs/development/web/woff2/brotli-static.patch
@@ -0,0 +1,36 @@
+diff a/cmake/FindBrotliDec.cmake b/cmake/FindBrotliDec.cmake
+--- a/cmake/FindBrotliDec.cmake
++++ b/cmake/FindBrotliDec.cmake
+@@ -18,10 +18,10 @@ find_path(BROTLIDEC_INCLUDE_DIRS
+     HINTS ${PC_BROTLIDEC_INCLUDEDIR}
+ )
+ 
+-find_library(BROTLIDEC_LIBRARIES
+-    NAMES brotlidec
+-    HINTS ${PC_BROTLIDEC_LIBDIR}
+-)
++if(NOT BUILD_SHARED_LIBS)
++  set(_S "STATIC_")
++endif()
++set(BROTLIDEC_LIBRARIES ${PC_BROTLIDEC_${_S}LIBRARIES})
+ 
+ include(FindPackageHandleStandardArgs)
+ find_package_handle_standard_args(BrotliDec
+diff a/cmake/FindBrotliEnc.cmake b/cmake/FindBrotliEnc.cmake
+--- a/cmake/FindBrotliEnc.cmake
++++ b/cmake/FindBrotliEnc.cmake
+@@ -18,10 +18,10 @@ find_path(BROTLIENC_INCLUDE_DIRS
+     HINTS ${PC_BROTLIENC_INCLUDEDIR}
+ )
+ 
+-find_library(BROTLIENC_LIBRARIES
+-    NAMES brotlienc
+-    HINTS ${PC_BROTLIENC_LIBDIR}
+-)
++if(NOT BUILD_SHARED_LIBS)
++  set(_S "STATIC_")
++endif()
++set(BROTLIENC_LIBRARIES ${PC_BROTLIENC_${_S}LIBRARIES})
+ 
+ include(FindPackageHandleStandardArgs)
+ find_package_handle_standard_args(BrotliEnc
diff --git a/pkgs/development/web/woff2/default.nix b/pkgs/development/web/woff2/default.nix
index a8a987a487a..40f7deca3cb 100644
--- a/pkgs/development/web/woff2/default.nix
+++ b/pkgs/development/web/woff2/default.nix
@@ -13,18 +13,18 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" "lib" ];
 
-  patches = stdenv.lib.optional static ./brotli-dependencies.patch;
+  # Need to explicitly link to brotlicommon
+  # https://github.com/google/woff2/pull/112
+  patches = stdenv.lib.optional static ./brotli-static.patch;
 
   nativeBuildInputs = [ cmake pkgconfig ];
 
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ]
+    ++ stdenv.lib.optional static "-DCMAKE_SKIP_RPATH:BOOL=TRUE";
 
   propagatedBuildInputs = [ brotli ];
 
-  postPatch = if static then ''
-    sed 's@NAMES brolidec@NAMES brolidec_static@' -i cmake/FindBrotliDec.cmake
-    sed 's@NAMES brolienc@NAMES brolienc_static@' -i cmake/FindBrotliEnc.cmake
-  '' else ''
+  postPatch = ''
     # without this binaries only get built if shared libs are disable
     sed 's@^if (NOT BUILD_SHARED_LIBS)$@if (TRUE)@g' -i CMakeLists.txt
   '';

```
