From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] qt6.qtwebengine: 6.140.0 -> 6.140.1
Date: Sat, 12 Dec 2026 15:20:28 +0000
Message-ID: <601400.patch.fb41944bad59@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/fb41944bad5982d25abbee54ff5645d377a131ff
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152028.uKdgeChzRe_S3M6g0Ibb_d4S3U_PrvO_wiWuYIXaWL4@z>

---
 .../clang-base-path-from-cmake-compiler.patch | 121 ------------------
 .../qt-6/modules/qtwebengine/default.nix      |   8 +-
 2 files changed, 5 insertions(+), 124 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch
index fe0d638fddff..913b796c9a3a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch
@@ -1,124 +1,3 @@
-From 3f9ac6721aaeb9e9dd6347164219dc99bfde2a29 Mon Sep 17 00:00:00 2001
-From: Louis Opter <louis@opter.org>
-Date: Sat, 2 May 2026 22:22:03 +0000
-Subject: [PATCH 1/2] CMake: rename QWELibClang_{BIN,BASE}_PATH to
- QWELibClang_LLVM_{BIN,BASE}_PATH
-
-These cache vars hold the LLVM installation prefix's bin dir and root
-directory -- where llvm-config and libclang.{so,dylib,dll} live -- but
-the unqualified names suggest "the path to the clang binary." Renaming
-makes the LLVM-prefix purpose explicit and frees the unqualified
-namespace for a separate compiler-invocation-prefix distinction
-introduced in a follow-up commit.
-
-No functional change.
----
- cmake/FindQWELibClang.cmake    | 24 ++++++++++++------------
- cmake/QtToolchainHelpers.cmake |  4 ++--
- 2 files changed, 14 insertions(+), 14 deletions(-)
-
-diff --git a/cmake/FindQWELibClang.cmake b/cmake/FindQWELibClang.cmake
-index 3f6f484..ef7d570 100644
---- a/cmake/FindQWELibClang.cmake
-+++ b/cmake/FindQWELibClang.cmake
-@@ -10,7 +10,7 @@ else()
- endif()
- 
- function(try_clang_executable Clang_EXECUTABLE)
--    if(NOT DEFINED QWELibClang_BIN_PATH)
-+    if(NOT DEFINED QWELibClang_LLVM_BIN_PATH)
-         # Extract the base dir from the clang executable
-         if(MSVC)
-             set(CLANG_PRINT_PATH_COMMAND /clang:-print-prog-name=clang)
-@@ -28,13 +28,13 @@ function(try_clang_executable Clang_EXECUTABLE)
-         file(TO_CMAKE_PATH "${clang_output}" clang_output) # $base_path/bin/clang
-         get_filename_component(clang_output "${clang_output}" DIRECTORY) # $base_path/bin
- 
--        set(QWELibClang_BIN_PATH "${clang_output}" CACHE INTERNAL "internal")
-+        set(QWELibClang_LLVM_BIN_PATH "${clang_output}" CACHE INTERNAL "internal")
-     endif()
- 
-     # Try to find the llvm-config executable, and extract the library location from it
-     find_program(QWELibClang_LLVM_CONFIG_EXECUTABLE
-         NAMES llvm-config
--        PATHS ${QWELibClang_BIN_PATH}
-+        PATHS ${QWELibClang_LLVM_BIN_PATH}
-         NO_DEFAULT_PATH)
- 
-     if (QWELibClang_LLVM_CONFIG_EXECUTABLE)
-@@ -45,17 +45,17 @@ function(try_clang_executable Clang_EXECUTABLE)
-             OUTPUT_STRIP_TRAILING_WHITESPACE
-         )
-         file(TO_CMAKE_PATH "${llvm_config_output}" llvm_config_output)
--        get_filename_component(QWELibClang_BAS_PATH "${llvm_config_output}" DIRECTORY)
-+        get_filename_component(QWELibClang_LLVM_BAS_PATH "${llvm_config_output}" DIRECTORY)
-     else()
-         # No llvm-config. Get the base path from the binary directory
-         # This is the expected path for Windows and macOS
--        get_filename_component(QWELibClang_BAS_PATH "${QWELibClang_BIN_PATH}" DIRECTORY)
-+        get_filename_component(QWELibClang_LLVM_BAS_PATH "${QWELibClang_LLVM_BIN_PATH}" DIRECTORY)
-     endif()
--    set(QWELibClang_BASE_PATH ${QWELibClang_BAS_PATH} CACHE INTERNAL "internal")
-+    set(QWELibClang_LLVM_BASE_PATH ${QWELibClang_LLVM_BAS_PATH} CACHE INTERNAL "internal")
- 
-     find_file(Libclang_LIBRARY
-         NAMES libclang.dll libclang.dylib libclang.so
--        PATHS ${llvm_config_output} ${QWELibClang_BIN_PATH} ${QWELibClang_BASE_PATH}/lib ${QWELibClang_BASE_PATH}/lib64
-+        PATHS ${llvm_config_output} ${QWELibClang_LLVM_BIN_PATH} ${QWELibClang_LLVM_BASE_PATH}/lib ${QWELibClang_LLVM_BASE_PATH}/lib64
-         NO_DEFAULT_PATH)
- 
-     get_filename_component(Libclang_LIBRARY_DIR "${Libclang_LIBRARY}" DIRECTORY)
-@@ -110,9 +110,9 @@ if(Clang_EXECUTABLE)
- endif()
- 
- # As a backup find the clang version used by pyside on CI
--if(NOT (QWELibClang_LIBRARY_DIR AND QWELibClang_BASE_PATH AND QWELibClang_BIN_PATH) AND DEFINED ENV{LLVM_DYNAMIC_LIBS_100})
-+if(NOT (QWELibClang_LIBRARY_DIR AND QWELibClang_LLVM_BASE_PATH AND QWELibClang_LLVM_BIN_PATH) AND DEFINED ENV{LLVM_DYNAMIC_LIBS_100})
-     unset(Clang_EXECUTABLE)
--    unset(QWELibClang_BIN_PATH CACHE)
-+    unset(QWELibClang_LLVM_BIN_PATH CACHE)
-     find_program(Clang_EXECUTABLE NAMES clang PATHS $ENV{LLVM_DYNAMIC_LIBS_100}/bin)
-     if(Clang_EXECUTABLE)
-         try_clang_executable(${Clang_EXECUTABLE})
-@@ -122,12 +122,12 @@ endif()
- include(FindPackageHandleStandardArgs)
- 
- find_package_handle_standard_args(QWELibClang
--    REQUIRED_VARS QWELibClang_LIBRARY_DIR QWELibClang_BASE_PATH QWELibClang_BIN_PATH
-+    REQUIRED_VARS QWELibClang_LIBRARY_DIR QWELibClang_LLVM_BASE_PATH QWELibClang_LLVM_BIN_PATH
-     VERSION_VAR QWELibClang_VERSION
- )
- 
--mark_as_advanced(QWELibClang_BIN_PATH)
--mark_as_advanced(QWELibClang_BASE_PATH)
-+mark_as_advanced(QWELibClang_LLVM_BIN_PATH)
-+mark_as_advanced(QWELibClang_LLVM_BASE_PATH)
- mark_as_advanced(QWELibClang_LIBRARY_DIR)
- mark_as_advanced(QWELibClang_RUNTIME_PATH)
- mark_as_advanced(QWELibClang_RESOURCE_PATH)
-diff --git a/cmake/QtToolchainHelpers.cmake b/cmake/QtToolchainHelpers.cmake
-index b0cd2dd..885fd53 100644
---- a/cmake/QtToolchainHelpers.cmake
-+++ b/cmake/QtToolchainHelpers.cmake
-@@ -404,7 +404,7 @@ macro(append_compiler_linker_sdk_setup)
-             )
-         endif()
-         list(APPEND gnArgArg
--            clang_base_path="${QWELibClang_BASE_PATH}"
-+            clang_base_path="${QWELibClang_LLVM_BASE_PATH}"
-             clang_version="${clang_runtime_path_version}"
-             clang_use_chrome_plugins=false
-             fatal_linker_warnings=false
-@@ -455,7 +455,7 @@ macro(append_compiler_linker_sdk_setup)
-         endif()
-     else()
-         if(QT_FEATURE_use_lld_linker OR QT_FEATURE_webengine_rust_build)
--            list(APPEND gnArgArg clang_base_path="${QWELibClang_BASE_PATH}")
-+            list(APPEND gnArgArg clang_base_path="${QWELibClang_LLVM_BASE_PATH}")
-             if (QT_FEATURE_webengine_rust_build)
-                 get_clang_runtime_path_version(clang_runtime_path_version)
-                 list(APPEND gnArgArg clang_version="${clang_runtime_path_version}")
-
 From 76d33954567d9d96a738a4f1e8baea69d66286b2 Mon Sep 17 00:00:00 2001
 From: Louis Opter <louis@opter.org>
 Date: Sat, 2 May 2026 22:22:55 +0000
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index f6df77b485b8..146af000f2cb 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -74,10 +74,10 @@
 qtModule {
   pname = "qtwebengine";
 
-  version = "6.140.0";
+  version = "6.140.1";
   src = fetchzip {
-    url = "mirror://qt/official_releases/qtwebengine/6.140/6.140.0/src/qtwebengine-everywhere-src-6.140.0.tar.xz";
-    hash = "sha256-t8n34Ica4VIfe026Ubk4hvdJvIPMWrm6eKMITd6evJs=";
+    url = "mirror://qt/official_releases/qtwebengine/6.140/6.140.1/src/qtwebengine-everywhere-src-6.140.1.tar.xz";
+    hash = "sha256-Fq79n/59ivHGvndFvqah3ULZ+V7DPU8hAUHkbSgkPjo=";
   };
 
   nativeBuildInputs = [
@@ -162,6 +162,8 @@ qtModule {
     "-DQT_FEATURE_pdf_xfa_tiff=ON"
     "-DQT_FEATURE_webengine_system_libevent=ON"
     "-DQT_FEATURE_webengine_system_ffmpeg=ON"
+    # force bypass the libavformat check, we apply the patch to our ffmpeg
+    "-DTEST_libavformat=ON"
     # android only. https://bugreports.qt.io/browse/QTBUG-100293
     # "-DQT_FEATURE_webengine_native_spellchecker=ON"
     "-DQT_FEATURE_webengine_kerberos=ON"
