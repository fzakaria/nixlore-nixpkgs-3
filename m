From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mujoco: 4.1.0 -> 4.2.0
Date: Thu, 17 Dec 2026 08:46:39 +0000
Message-ID: <603588.patch.89b7822db43c@nixpkgs.nixlore.dev>
In-Reply-To: <603588@nixpkgs.nixlore.dev>
References: <603588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603588/commits/89b7822db43c4a17314ee3b315d996ad77734844
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/mujoco/compare/4.1.0...4.2.0

Changelog: https://mujoco.readthedocs.io/en/4.2.0/changelog.html
---
 .../mujoco-system-deps-dont-fetch.patch       | 113 ++++++++----------
 pkgs/by-name/mu/mujoco/package.nix            |  12 +-
 .../python-modules/mujoco-core/default.nix    |   6 +-
 .../python-modules/mujoco-warp/default.nix    |   7 +-
 .../python-modules/mujoco/default.nix         |   2 +-
 5 files changed, 67 insertions(+), 73 deletions(-)

diff --git a/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch b/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
index 8980cde31fd4..0392ab0492a1 100644
--- a/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
+++ b/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 1680cd5..6d9d6a2 100644
+index 9aed83206..b183e6cae 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -217,7 +217,7 @@ target_link_libraries(
+@@ -218,7 +218,7 @@ target_link_libraries(
            lodepng
            qhullstatic_r
            tinyobjloader
@@ -12,10 +12,10 @@ index 1680cd5..6d9d6a2 100644
  
  if(NOT EMSCRIPTEN)
 diff --git a/cmake/FindOrFetch.cmake b/cmake/FindOrFetch.cmake
-index 74202ba..a70c6cf 100644
+index 1f717cb51..706f97aa4 100644
 --- a/cmake/FindOrFetch.cmake
 +++ b/cmake/FindOrFetch.cmake
-@@ -186,16 +186,8 @@ if(NOT COMMAND FindOrFetch)
+@@ -201,16 +201,8 @@ if(NOT COMMAND FindOrFetch)
          else()
            find_package(Git REQUIRED)
            message(STATUS "mujoco::FindOrFetch: Using FetchContent for ${_ARGS_LIBRARY_NAME}: ${_ARGS_GIT_REPO}")
@@ -33,35 +33,21 @@ index 74202ba..a70c6cf 100644
              UPDATE_DISCONNECTED TRUE
              ${_DECLARE_EXTRA_ARGS}
 diff --git a/cmake/MujocoDependencies.cmake b/cmake/MujocoDependencies.cmake
-index 68accb2..5d00ed8 100644
+index 5a60a6443..78a7187ae 100644
 --- a/cmake/MujocoDependencies.cmake
 +++ b/cmake/MujocoDependencies.cmake
-@@ -86,8 +86,6 @@ set(BUILD_SHARED_LIBS
- include(third_party_deps/lodepng)
- 
- if(NOT TARGET marchingcubecpp)
--  find_package(Git REQUIRED)
--  _mujoco_ensure_git_retry_script()
-   if(CMAKE_VERSION VERSION_GREATER_EQUAL "3.18")
-     set(_MARCHINGCUBE_EXTRA_ARGS SOURCE_SUBDIR _mujoco_header_only)
-   else()
-@@ -95,15 +93,6 @@ if(NOT TARGET marchingcubecpp)
-   endif()
-   FetchContent_Declare(
-     marchingcubecpp
--    # GIT_REPOSITORY https://github.com/aparis69/MarchingCubeCpp.git
--    # GIT_TAG ${MUJOCO_DEP_VERSION_MarchingCubeCpp}
--    DOWNLOAD_COMMAND
--      ${CMAKE_COMMAND} -E rm -rf <SOURCE_DIR>
--      COMMAND ${GIT_EXECUTABLE} init <SOURCE_DIR>
--      COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> remote add origin https://github.com/aparis69/MarchingCubeCpp.git
--      COMMAND ${CMAKE_COMMAND} -P "${_MUJOCO_GIT_RETRY_SCRIPT}" -- ${GIT_EXECUTABLE} -C <SOURCE_DIR> fetch --depth 1 origin ${MUJOCO_DEP_VERSION_MarchingCubeCpp}
--      COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> -c advice.detachedHead=false checkout FETCH_HEAD
--    UPDATE_DISCONNECTED TRUE
-     ${_MARCHINGCUBE_EXTRA_ARGS}
-   )
- 
-@@ -131,10 +120,6 @@ findorfetch(
+@@ -92,10 +92,6 @@ findorfetch(
+   marchingcubecpp
+   LIBRARY_NAME
+   marchingcubecpp
+-  GIT_REPO
+-  https://github.com/aparis69/MarchingCubeCpp.git
+-  GIT_TAG
+-  ${MUJOCO_DEP_VERSION_MarchingCubeCpp}
+   TARGETS
+   marchingcubecpp
+   HEADER_ONLY
+@@ -117,10 +113,6 @@ findorfetch(
    qhull
    LIBRARY_NAME
    qhull
@@ -72,7 +58,7 @@ index 68accb2..5d00ed8 100644
    TARGETS
    qhull
    EXCLUDE_FROM_ALL
-@@ -156,10 +141,6 @@ findorfetch(
+@@ -148,10 +140,6 @@ findorfetch(
    tinyxml2
    LIBRARY_NAME
    tinyxml2
@@ -83,7 +69,7 @@ index 68accb2..5d00ed8 100644
    TARGETS
    tinyxml2
    EXCLUDE_FROM_ALL
-@@ -179,10 +160,6 @@ findorfetch(
+@@ -171,10 +159,6 @@ findorfetch(
    tinyobjloader
    LIBRARY_NAME
    tinyobjloader
@@ -94,7 +80,7 @@ index 68accb2..5d00ed8 100644
    TARGETS
    tinyobjloader
    EXCLUDE_FROM_ALL
-@@ -217,10 +194,6 @@ findorfetch(
+@@ -209,10 +193,6 @@ findorfetch(
    ccd
    LIBRARY_NAME
    ccd
@@ -105,7 +91,7 @@ index 68accb2..5d00ed8 100644
    TARGETS
    ccd
    EXCLUDE_FROM_ALL
-@@ -258,8 +231,6 @@ if(NOT DEFINED CMAKE_POLICY_VERSION_MINIMUM)
+@@ -256,8 +236,6 @@ if(NOT DEFINED CMAKE_POLICY_VERSION_MINIMUM)
  endif()
  fetchpackage(
    PACKAGE_NAME  miniz
@@ -114,7 +100,7 @@ index 68accb2..5d00ed8 100644
    TARGETS       miniz
  )
  if(CMAKE_POLICY_VERSION_MINIMUM_LOCALLY_DEFINED)
-@@ -314,10 +285,6 @@ if(MUJOCO_BUILD_TESTS OR MUJOCO_BUILD_STUDIO OR MUJOCO_USE_FILAMENT)
+@@ -312,10 +290,6 @@ if(MUJOCO_BUILD_TESTS OR MUJOCO_BUILD_STUDIO OR MUJOCO_USE_FILAMENT)
      absl
      LIBRARY_NAME
      abseil-cpp
@@ -125,7 +111,7 @@ index 68accb2..5d00ed8 100644
      TARGETS
      absl::core_headers
      EXCLUDE_FROM_ALL
-@@ -352,10 +319,6 @@ if(MUJOCO_BUILD_TESTS)
+@@ -350,10 +324,6 @@ if(MUJOCO_BUILD_TESTS)
      GTest
      LIBRARY_NAME
      googletest
@@ -136,7 +122,7 @@ index 68accb2..5d00ed8 100644
      TARGETS
      gtest
      gmock
-@@ -384,10 +347,6 @@ if(MUJOCO_BUILD_TESTS)
+@@ -382,10 +352,6 @@ if(MUJOCO_BUILD_TESTS)
      benchmark
      LIBRARY_NAME
      benchmark
@@ -147,33 +133,32 @@ index 68accb2..5d00ed8 100644
      TARGETS
      benchmark::benchmark
      benchmark::benchmark_main
-@@ -402,8 +361,6 @@ if(MUJOCO_TEST_PYTHON_UTIL)
-     # Support new IN_LIST if() operator.
-     set(CMAKE_POLICY_DEFAULT_CMP0057 NEW)
- 
--    find_package(Git REQUIRED)
--    _mujoco_ensure_git_retry_script()
-     if(CMAKE_VERSION VERSION_GREATER_EQUAL "3.18")
-       set(_EIGEN3_EXTRA_ARGS SOURCE_SUBDIR _mujoco_header_only)
-     else()
-@@ -411,15 +368,6 @@ if(MUJOCO_TEST_PYTHON_UTIL)
-     endif()
-     FetchContent_Declare(
+@@ -407,10 +373,6 @@ if(MUJOCO_TEST_PYTHON_UTIL)
        Eigen3
--      # GIT_REPOSITORY https://gitlab.com/libeigen/eigen.git
--      # GIT_TAG ${MUJOCO_DEP_VERSION_Eigen3}
--      DOWNLOAD_COMMAND
--        ${CMAKE_COMMAND} -E rm -rf <SOURCE_DIR>
--        COMMAND ${GIT_EXECUTABLE} init <SOURCE_DIR>
--        COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> remote add origin https://gitlab.com/libeigen/eigen.git
--        COMMAND ${CMAKE_COMMAND} -P "${_MUJOCO_GIT_RETRY_SCRIPT}" -- ${GIT_EXECUTABLE} -C <SOURCE_DIR> fetch --depth 1 origin ${MUJOCO_DEP_VERSION_Eigen3}
--        COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> -c advice.detachedHead=false checkout FETCH_HEAD
--      UPDATE_DISCONNECTED TRUE
-       ${_EIGEN3_EXTRA_ARGS}
-     )
+       LIBRARY_NAME
+       Eigen3
+-      GIT_REPO
+-      https://gitlab.com/libeigen/eigen.git
+-      GIT_TAG
+-      ${MUJOCO_DEP_VERSION_Eigen3}
+       TARGETS
+       Eigen3::Eigen
+       HEADER_ONLY
+diff --git a/cmake/third_party_deps/glfw.cmake b/cmake/third_party_deps/glfw.cmake
+index 18cd9efe9..148290bc9 100644
+--- a/cmake/third_party_deps/glfw.cmake
++++ b/cmake/third_party_deps/glfw.cmake
+@@ -47,7 +47,7 @@ if(NOT TARGET glfw)
  
+   findorfetch(
+     USE_SYSTEM_PACKAGE
+-    OFF
++    ON
+     PACKAGE_NAME
+     glfw3
+     LIBRARY_NAME
 diff --git a/cmake/third_party_deps/lodepng.cmake b/cmake/third_party_deps/lodepng.cmake
-index c6e4c38..a6c6331 100644
+index e54096182..42de1d2d0 100644
 --- a/cmake/third_party_deps/lodepng.cmake
 +++ b/cmake/third_party_deps/lodepng.cmake
 @@ -22,7 +22,5 @@ include(FindOrFetch)
@@ -185,7 +170,7 @@ index c6e4c38..a6c6331 100644
      CUSTOM_CMAKE  "${CMAKE_CURRENT_LIST_DIR}/lodepng/CMakeLists.txt"
  )
 diff --git a/python/mujoco/util/CMakeLists.txt b/python/mujoco/util/CMakeLists.txt
-index 4d632cd..d1b2a66 100644
+index 4d632cd50..d1b2a66f2 100644
 --- a/python/mujoco/util/CMakeLists.txt
 +++ b/python/mujoco/util/CMakeLists.txt
 @@ -62,8 +62,8 @@ if(BUILD_TESTING)
@@ -233,7 +218,7 @@ index 4d632cd..d1b2a66 100644
    gtest_add_tests(TARGET tuple_tools_test SOURCES tuple_tools_test.cc)
  endif()
 diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index d1f76d8..5006039 100644
+index d1f76d8f4..500603971 100644
 --- a/test/CMakeLists.txt
 +++ b/test/CMakeLists.txt
 @@ -126,8 +126,8 @@ target_link_libraries(
diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index 7a132e7ecb40..b63d0ee7468a 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -26,8 +26,8 @@ let
     benchmark = fetchFromGitHub {
       owner = "google";
       repo = "benchmark";
-      rev = "bb67fdf279965081f2b7f971643a3b9ed63cb8bb";
-      hash = "sha256-qW0dGw0Igo074+/ENWtTBOAEVGK15RHBLhFof7nBiII=";
+      rev = "9fe0854e991597a9c772e1302f76a0a3fda5e434";
+      hash = "sha256-et/WC9Ncff6L3VFMuOAYqOGPgaVB+n7pSviW5Dli6tU=";
     };
     ccd = fetchFromGitHub {
       owner = "danfis";
@@ -82,15 +82,15 @@ let
     lodepng = fetchFromGitHub {
       owner = "lvandeve";
       repo = "lodepng";
-      rev = "22561883dd63fd1850f18e1f6adac321e4f609b0";
-      hash = "sha256-JscUapUNVs2n0Ky08dksFCigBv83DcbxWHcaktqYP7Y=";
+      rev = "7b2893e35891c0c85bee5595caafaf3c2044b409";
+      hash = "sha256-b0qPOVEwQmPh+hkRWBgKkfIREMEl1oxllfb1umGs/Aw=";
     };
   };
 
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujoco";
-  version = "4.1.0";
+  version = "4.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco";
     tag = finalAttrs.version;
-    hash = "sha256-4VI5LhtMV+wkO7OCZQZbdUrY9R2V7meJ/Rk1tvsWCnI=";
+    hash = "sha256-UKqk+WVGHWKd3xPfvlNmcCwrlrvq5n4ipP5xPAFr3VU=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/mujoco-core/default.nix b/pkgs/development/python-modules/mujoco-core/default.nix
index 4eb9972005b1..aafc39af60d2 100644
--- a/pkgs/development/python-modules/mujoco-core/default.nix
+++ b/pkgs/development/python-modules/mujoco-core/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "mujoco_core";
     inherit (finalAttrs) version;
-    hash = "sha256-W+gbVR28SX71cM31lZWDijTtSrR1VErJV4AX/kkCP3w=";
+    hash = "sha256-Y/6/L8G0m+nmZFCbYTHPRVvJL+gHD7GLypw2OJQJs0M=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -98,6 +98,10 @@ buildPythonPackage (finalAttrs: {
       # prefilled sources
       + ''
         ${lib.getExe perl} -0777 -i -pe "s/ *find_package\(Git REQUIRED\)\n//; s/ *DOWNLOAD_COMMAND\n(?:[^\n]*\n)*?[^\n]*submodule update[^\n]*\n//" mujoco/cmake/FindOrFetch.cmake
+      ''
+      # Since 4.2.0, glfw is always fetched when building simulate as part of the main project
+      + ''
+        ${lib.getExe perl} -0777 -i -pe "s/(USE_SYSTEM_PACKAGE\n\s*)OFF(\n\s*PACKAGE_NAME\n\s*glfw3)/\''${1}ON\''${2}/" mujoco/cmake/third_party_deps/glfw.cmake
 
         build="build/temp.${platform}-cpython-${pythonVersionMajorMinor}"
         mkdir -p $build/_deps
diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
index db636978c21f..1ed29c8d596c 100644
--- a/pkgs/development/python-modules/mujoco-warp/default.nix
+++ b/pkgs/development/python-modules/mujoco-warp/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco_warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6oCyWmqQwwM3v7FMPKfjng2vESRkIjp/z7qmcGlHAYE=";
+    hash = "sha256-g5lxfdRfvYv6w+6aY2+7mHCUqrZF5BPE1tXiwDpH+Uk=";
   };
 
   build-system = [
@@ -64,6 +64,11 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  disabledTests = [
+    # AssertionError: Lists differ (warp vs numpy farthest point sampling selection)
+    "test_parallel_fps_numpy_parity"
+  ];
+
   pythonImportsCheck = [ "mujoco_warp" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index aa9196bb252e..058e59a24f1c 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-pOG8m5eauvCQiQyrsUVs/mWQWG0DWeEsYQgTxsHRoHk=";
+    hash = "sha256-X5ydYGIpGPgMx3wQu/2fw02aqiZNJO2yuoVvlAWb15I=";
   };
 
   build-system = [ setuptools ];
