From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/37] libultrahdr: 1.4.0 -> 2.0.2
Date: Wed, 11 Nov 2026 14:25:49 +0000
Message-ID: <586747.patch.920e9f1f1376@nixpkgs.nixlore.dev>
In-Reply-To: <586747@nixpkgs.nixlore.dev>
References: <586747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586747/commits/920e9f1f137612d9f3fce69b60ee8c0310a60a1c
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Drop the gcc15 cstdint and big-endian test fetchpatches, both are
  included in the 2.0.2 release.
- Refresh gtest.patch for the restructured test target: v2.0.x tests
  use gmock, so link -lgmock -lgtest -lgtest_main instead of the bundled
  ExternalProject gtest.
- Refresh remove-platform-and-detection-logic.patch: upstream added a
  FreeBSD platform branch since 1.4.0.
- Disable new default-on UHDR_ENABLE_HEIF (libheif not wired up) to keep
  the build deterministic and match pre-2.0 packaging.

Assisted-by: Claude-Code:GLM-5.2
Assisted-by: Claude-Code:GPT-6.3
Assisted-by: Claude-Code:GLM-5.4
---
 pkgs/by-name/li/libultrahdr/gtest.patch       | 26 +++++++++++-------
 pkgs/by-name/li/libultrahdr/package.nix       | 27 +++++++------------
 .../remove-platform-and-detection-logic.patch | 25 ++++++++---------
 3 files changed, 37 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/li/libultrahdr/gtest.patch b/pkgs/by-name/li/libultrahdr/gtest.patch
index 50f70c38a5b5..0a784819991a 100644
--- a/pkgs/by-name/li/libultrahdr/gtest.patch
+++ b/pkgs/by-name/li/libultrahdr/gtest.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 5128335..bacf495 100644
+index a6ed814..11fb01b 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -536,16 +536,6 @@ if(UHDR_BUILD_TESTS)
+@@ -564,16 +564,6 @@ if(UHDR_BUILD_TESTS)
      set(GTEST_LIB_PREFIX ${GTEST_BINARY_DIR}/lib/)
    endif()
    set(GTEST_BOTH_LIBRARIES ${GTEST_LIB_PREFIX}${GTEST_LIB} ${GTEST_LIB_PREFIX}${GTEST_LIB_MAIN})
@@ -17,13 +17,16 @@ index 5128335..bacf495 100644
 -      INSTALL_COMMAND ""
 -  )
  endif()
- 
+
  if(UHDR_BUILD_BENCHMARK)
-@@ -675,16 +665,15 @@ endif()
- 
+@@ -807,22 +797,21 @@ endif()
+
  if(UHDR_BUILD_TESTS)
    add_executable(ultrahdr_unit_test ${UHDR_TEST_SRCS_LIST})
 -  add_dependencies(ultrahdr_unit_test ${GTEST_TARGET_NAME} ${UHDR_CORE_LIB_NAME})
+   if(TARGET libheif)
+     add_dependencies(ultrahdr_unit_test ${LIBHEIF_TARGET_NAME})
+   endif()
    target_compile_options(ultrahdr_unit_test PRIVATE ${UHDR_WERROR_FLAGS})
    target_include_directories(ultrahdr_unit_test PRIVATE
      ${PRIVATE_INCLUDE_DIR}
@@ -33,7 +36,12 @@ index 5128335..bacf495 100644
    if(UHDR_BUILD_FUZZERS)
      target_link_options(ultrahdr_unit_test PRIVATE -fsanitize=fuzzer-no-link)
    endif()
--  target_link_libraries(ultrahdr_unit_test ${UHDR_CORE_LIB_NAME} ${GTEST_BOTH_LIBRARIES})
-+  target_link_libraries(ultrahdr_unit_test ${UHDR_CORE_LIB_NAME} -lgtest -lgtest_main)
-   add_test(NAME UHDRUnitTests, COMMAND ultrahdr_unit_test)
- endif()
+   if(UHDR_ENABLE_SMPTE2094_50)
+-    target_link_libraries(ultrahdr_unit_test ${UHDR_CORE_LIB_NAME} ${GTEST_BOTH_LIBRARIES} smpte2094_50_utils ${PRIVATE_LINK_LIBS})
++    target_link_libraries(ultrahdr_unit_test ${UHDR_CORE_LIB_NAME} -lgmock -lgtest -lgtest_main smpte2094_50_utils ${PRIVATE_LINK_LIBS})
+   else()
+-    target_link_libraries(ultrahdr_unit_test ${UHDR_CORE_LIB_NAME} ${GTEST_BOTH_LIBRARIES} ${PRIVATE_LINK_LIBS})
++    target_link_libraries(ultrahdr_unit_test ${UHDR_CORE_LIB_NAME} -lgmock -lgtest -lgtest_main ${PRIVATE_LINK_LIBS})
+   endif()
+   if(LIBHEIF_LIB_PREFIX)
+     set_target_properties(ultrahdr_unit_test PROPERTIES BUILD_RPATH "${LIBHEIF_LIB_PREFIX}")
diff --git a/pkgs/by-name/li/libultrahdr/package.nix b/pkgs/by-name/li/libultrahdr/package.nix
index be972e4e4a0b..984c95daf525 100644
--- a/pkgs/by-name/li/libultrahdr/package.nix
+++ b/pkgs/by-name/li/libultrahdr/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   replaceVars,
   cmake,
   ninja,
@@ -15,14 +14,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.4.0";
+  version = "2.0.2";
   pname = "libultrahdr";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "libultrahdr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SLhHiwuyHzVx/Kv+eBy8LzHTnShKXlJoszxZNPATbhs=";
+    hash = "sha256-vCa3ibxC0e+ohh50ZR+uh4QFRxJrX5MRkIsZM0vobVs=";
   };
 
   outputs = [
@@ -31,12 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # Fix build with gcc 15 by adding missing cstdint header
-    (fetchpatch {
-      url = "https://github.com/google/libultrahdr/commit/5fa99b5271a3c80a13c78062d7adc6310222dd8e.patch";
-      hash = "sha256-o6lbDOdx+ZrCy/Iq02WjM9Tas8C5P/FMwUtXMUCoZGY=";
-    })
-
     (replaceVars ./gtest.patch {
       GTEST_INCLUDE_DIRS = "${lib.getDev gtest}/include";
     })
@@ -45,15 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Also drop arch-specific compile and optimization flags to ensure
     # packaging friendliness.
     # Based on https://github.com/google/libultrahdr/pull/383
-    # modified to target 1.4.0 instead of main
+    # modified to target 2.0.2 instead of main
     ./remove-platform-and-detection-logic.patch
-
-    # fix tests on big-endian
-    # https://github.com/google/libultrahdr/pull/396
-    (fetchpatch {
-      url = "https://github.com/google/libultrahdr/commit/13a058f452d846e43d4691f6885eeeaa8b0ea8d0.patch";
-      hash = "sha256-2ZVvBMz8wQLEThuXdRJbbx5m2ouRZpxVWoH88RLmit4=";
-    })
   ];
 
   # CMake incorrect absolute include/lib paths: https://github.com/NixOS/nixpkgs/issues/144170
@@ -75,9 +61,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "UHDR_BUILD_TESTS" true)
+    # v2.0.x gained optional HEIF/AVIF support via libheif, enabled by
+    # default. libheif is not wired up here, so disable it explicitly to
+    # get a deterministic build (otherwise upstream warns and silently
+    # disables it) and to match pre-2.0 packaging.
+    (lib.cmakeBool "UHDR_ENABLE_HEIF" false)
     # Build disables install target in cross-compilation mode so
     # cross-compilation would fail on NixOS. Force flag to false.
-    # See https://github.com/google/libultrahdr/blob/8cbc983d2f6c2171af5cbcdb8801102f83fe92ab/CMakeLists.txt#L153
+    # See https://github.com/google/libultrahdr/blob/v${finalAttrs.version}/CMakeLists.txt#L148
     (lib.cmakeBool "CMAKE_CROSSCOMPILING" false)
   ];
 
diff --git a/pkgs/by-name/li/libultrahdr/remove-platform-and-detection-logic.patch b/pkgs/by-name/li/libultrahdr/remove-platform-and-detection-logic.patch
index 5c3521be65a6..832066fb1c27 100644
--- a/pkgs/by-name/li/libultrahdr/remove-platform-and-detection-logic.patch
+++ b/pkgs/by-name/li/libultrahdr/remove-platform-and-detection-logic.patch
@@ -6,15 +6,12 @@ Subject: [PATCH] Remove platform and architecture detection logic
 Also drop arch-specific compile and optimization flags to ensure
 packaging friendliness.
 ---
- CMakeLists.txt      | 104 +++-----------------------------------------
- cmake/package.cmake |   3 --
- 2 files changed, 5 insertions(+), 102 deletions(-)
 
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 51283356..07ed9100 100644
+index a6ed814..e705310 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -25,44 +25,6 @@ project(libuhdr
+@@ -19,44 +19,6 @@ project(libuhdr
          LANGUAGES C CXX
          DESCRIPTION "Library for encoding and decoding ultrahdr images")
  
@@ -24,6 +21,7 @@ index 51283356..07ed9100 100644
 -if(${CMAKE_SYSTEM_NAME} MATCHES "Linux")
 -elseif(${CMAKE_SYSTEM_NAME} MATCHES "Emscripten")
 -elseif(${CMAKE_SYSTEM_NAME} MATCHES "Android")
+-elseif(${CMAKE_SYSTEM_NAME} MATCHES "FreeBSD")
 -elseif(WIN32)
 -elseif(APPLE)
 -else()
@@ -55,11 +53,10 @@ index 51283356..07ed9100 100644
 -else()
 -  message(FATAL_ERROR "Architecture: ${CMAKE_SYSTEM_PROCESSOR} not recognized")
 -endif()
--
- ###########################################################
- # Directories
- ###########################################################
-@@ -287,45 +228,9 @@ elseif(EMSCRIPTEN)
+ 
+ # Cross compiling on macOS. The cross compiling architecture should override
+ # auto-detected system architecture settings.
+@@ -286,45 +248,9 @@ elseif(EMSCRIPTEN)
                             or try 'cmake -DUHDR_BUILD_DEPS=1'")
      endif()
    endif()
@@ -108,7 +105,7 @@ index 51283356..07ed9100 100644
  endif()
  
  ###########################################################
-@@ -585,7 +490,8 @@ set_property(DIRECTORY PROPERTY ADDITIONAL_MAKE_CLEAN_FILES
+@@ -613,7 +539,8 @@ set_property(DIRECTORY PROPERTY ADDITIONAL_MAKE_CLEAN_FILES
  ###########################################################
  file(GLOB UHDR_CORE_SRCS_LIST "${SOURCE_DIR}/src/*.cpp")
  if(UHDR_ENABLE_INTRINSICS)
@@ -119,10 +116,10 @@ index 51283356..07ed9100 100644
      list(APPEND UHDR_CORE_SRCS_LIST ${UHDR_CORE_NEON_SRCS_LIST})
    endif()
 diff --git a/cmake/package.cmake b/cmake/package.cmake
-index 2e3649aa..5a416c22 100644
+index f5fac27..200c9b5 100644
 --- a/cmake/package.cmake
 +++ b/cmake/package.cmake
-@@ -29,9 +29,7 @@ if("${CMAKE_SYSTEM_NAME}" STREQUAL "")
+@@ -23,9 +23,7 @@ if("${CMAKE_SYSTEM_NAME}" STREQUAL "")
    message(FATAL_ERROR "Failed to determine CPACK_SYSTEM_NAME. Is CMAKE_SYSTEM_NAME set?" )
  endif()
  string(TOLOWER "${CMAKE_SYSTEM_NAME}" CPACK_SYSTEM_NAME)
@@ -132,7 +129,7 @@ index 2e3649aa..5a416c22 100644
  set(CPACK_RESOURCE_FILE_LICENSE ${CMAKE_SOURCE_DIR}/LICENSE)
  set(CPACK_PACKAGING_INSTALL_PREFIX ${CMAKE_INSTALL_PREFIX})
  
-@@ -46,7 +44,6 @@ elseif(UNIX)
+@@ -40,7 +38,6 @@ elseif(UNIX)
      set(CPACK_DEBIAN_PACKAGE_HOMEPAGE ${CPACK_PACKAGE_HOMEPAGE_URL})
    elseif(EXISTS "/etc/redhat-release")
      set(CPACK_GENERATOR "RPM")
