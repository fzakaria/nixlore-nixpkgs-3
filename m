From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dragonflydb: 1.39.0 -> 2.1.0
Date: Sun, 29 Nov 2026 18:16:05 +0000
Message-ID: <595159.patch.ecd6b006f461@nixpkgs.nixlore.dev>
In-Reply-To: <595159@nixpkgs.nixlore.dev>
References: <595159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595159/commits/ecd6b006f461daac9d6c2de3eb286504fe7f90de
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129181605.urJLLrs7rQtx7qL3dPH5wMcmpZ5sZPj7g_eIJ4frifk@z>

---
 doc/release-notes/rl-2705.section.md          |  2 +
 .../dr/dragonflydb/external-libs.patch        | 68 +++++++++----------
 .../dr/dragonflydb/helio-third-party.patch    | 60 ++++++++--------
 pkgs/by-name/dr/dragonflydb/package.nix       | 39 ++++++-----
 4 files changed, 81 insertions(+), 88 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f15fe0add983..b91f4f1dd821 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -54,6 +54,8 @@
 
 - `mautrix-gmessages` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
 
+- `dragonflydb` has been updated to 2.1, which upstream relicensed from BSL 1.1 to the [Dragonfly Source-Available License](https://github.com/dragonflydb/dragonfly/blob/v2.1/LICENSE.md). The package is no longer redistributable.
+
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
 - `sherpa-onnx` has been updated to 2.0, which no longer embeds espeak-ng and piper-phonemize. Text-to-speech callers that relied on piper models have to phonemize outside the library and pass `phoneme_codepoints` or `tokens` instead of `text`.
diff --git a/pkgs/by-name/dr/dragonflydb/external-libs.patch b/pkgs/by-name/dr/dragonflydb/external-libs.patch
index 23a3de6ec996..ce2bcc68ae80 100644
--- a/pkgs/by-name/dr/dragonflydb/external-libs.patch
+++ b/pkgs/by-name/dr/dragonflydb/external-libs.patch
@@ -1,5 +1,5 @@
 diff --git a/src/external_libs.cmake b/src/external_libs.cmake
-index 5a98540..1c5ab6d 100644
+index 13d3079..9e67a52 100644
 --- a/src/external_libs.cmake
 +++ b/src/external_libs.cmake
 @@ -1,7 +1,6 @@
@@ -11,32 +11,25 @@ index 5a98540..1c5ab6d 100644
    CONFIGURE_COMMAND echo
    BUILD_IN_SOURCE 1
    BUILD_COMMAND ${DFLY_TOOLS_MAKE} all
-@@ -19,20 +18,16 @@ endif()
- 
+@@ -14,7 +13,7 @@ add_third_party(
+ # Header-only, so we only fetch the headers.
  add_third_party(
-   dconv
--  GIT_REPOSITORY https://github.com/google/double-conversion
--  # URL https://github.com/google/double-conversion/archive/refs/tags/v3.3.1.tar.gz
--  GIT_TAG 0604b4c
--  PATCH_COMMAND ${SED_REPL} "/static const std::ctype/d"
--                <SOURCE_DIR>/double-conversion/string-to-double.cc
--  COMMAND ${SED_REPL} "/std::use_facet</d" <SOURCE_DIR>/double-conversion/string-to-double.cc
--  COMMAND ${SED_REPL} "s/cType.tolower/std::tolower/g" <SOURCE_DIR>/double-conversion/string-to-double.cc
-+  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/dconv/. <SOURCE_DIR>
-+  PATCH_COMMAND echo
-+  CMAKE_PASS_FLAGS "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-   LIB libdouble-conversion.a
- )
+   dragonbox
+-  URL https://github.com/jk-jeon/dragonbox/archive/beeeef91cf6fef89a4d4ba5e95d47ca64ccb3a44.tar.gz
++  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/dragonbox/. <SOURCE_DIR>
+   CONFIGURE_COMMAND echo skip
+   BUILD_COMMAND echo skip
+   INSTALL_COMMAND cp -r <SOURCE_DIR>/include/dragonbox ${THIRD_PARTY_LIB_DIR}/dragonbox/include/
+@@ -23,7 +22,7 @@ add_third_party(
  
  add_third_party(
    reflex
--  URL https://github.com/Genivia/RE-flex/archive/refs/tags/v5.2.2.tar.gz
+-  URL https://github.com/Genivia/RE-flex/archive/refs/tags/v6.5.0.tar.gz
 +  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/reflex/. <SOURCE_DIR>
    PATCH_COMMAND autoreconf -fi
    CONFIGURE_COMMAND <SOURCE_DIR>/configure --disable-avx2 --prefix=${THIRD_PARTY_LIB_DIR}/reflex
            CXX=${CMAKE_CXX_COMPILER} CC=${CMAKE_C_COMPILER}
- )
-@@ -41,16 +36,14 @@ set(REFLEX "${THIRD_PARTY_LIB_DIR}/reflex/bin/reflex")
+@@ -39,16 +38,14 @@ ExternalProject_Add_StepTargets(reflex_project reflex_executable)
  
  add_third_party(
    jsoncons
@@ -55,20 +48,25 @@ index 5a98540..1c5ab6d 100644
  
    BUILD_IN_SOURCE 1
    CONFIGURE_COMMAND echo skip
-@@ -65,7 +58,7 @@ set(MIMALLOC_C_FLAGS "-O3 -g -DMI_STAT=1 -DNDEBUG")
- file(MAKE_DIRECTORY ${MIMALLOC_INCLUDE_DIR})
- 
+@@ -71,12 +68,7 @@ file(MAKE_DIRECTORY ${MIMALLOC_INCLUDE_DIR})
  ExternalProject_Add(mimalloc2_project
--  URL https://github.com/microsoft/mimalloc/archive/refs/tags/v2.2.4.tar.gz
-+  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/mimalloc224/. <SOURCE_DIR>
-   DOWNLOAD_DIR ${THIRD_PARTY_DIR}/mimalloc2
-   SOURCE_DIR ${THIRD_PARTY_DIR}/mimalloc2
-   # INSTALL_DIR ${MIMALLOC_ROOT_DIR}
-@@ -119,23 +112,21 @@ set_target_properties(TRDP::mimalloc2 PROPERTIES IMPORTED_LOCATION ${MIMALLOC_RO
+   # Download via the shared retry policy (see note above). HELIO_CMAKE_DIR is
+   # exported by helio/cmake/third_party.cmake.
+-  DOWNLOAD_COMMAND ${CMAKE_COMMAND}
+-      -DURL=${MIMALLOC_URL}
+-      -DDEST=${THIRD_PARTY_DIR}/mimalloc2-src-archive
+-      -DEXTRACT_DIR=${THIRD_PARTY_DIR}/mimalloc2
+-      -DEXPECTED_HASH=${MIMALLOC_SHA256}
+-      -P ${HELIO_CMAKE_DIR}/download_retry.cmake
++  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/mimalloc252/. <SOURCE_DIR>
+   # DOWNLOAD_DIR (the download step's working dir) must differ from the source
+   # dir: download_retry.cmake removes EXTRACT_DIR (=the source dir) before
+   # moving the extracted tree into place, so it must not be the step's own CWD.
+@@ -130,23 +122,21 @@ set_target_properties(TRDP::mimalloc2 PROPERTIES IMPORTED_LOCATION ${MIMALLOC_RO
  
  add_third_party(
    croncpp
--  URL https://github.com/mariusbancila/croncpp/archive/refs/tags/v2023.03.30.tar.gz
+-  URL https://github.com/mariusbancila/croncpp/archive/refs/tags/v2026.08.12.tar.gz
 +  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/croncpp/. <SOURCE_DIR>
    LIB "none"
  )
@@ -76,7 +74,7 @@ index 5a98540..1c5ab6d 100644
  if (WITH_SEARCH)
    add_third_party(
      uni-algo
--    URL https://github.com/uni-algo/uni-algo/archive/refs/tags/v1.0.0.tar.gz
+-    URL https://github.com/uni-algo/uni-algo/archive/refs/tags/v1.2.0.tar.gz
 +    DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/uni-algo/. <SOURCE_DIR>
  
      CMAKE_PASS_FLAGS "-DCMAKE_CXX_STANDARD:STRING=20"
@@ -91,20 +89,20 @@ index 5a98540..1c5ab6d 100644
  
      BUILD_COMMAND echo SKIP
      INSTALL_COMMAND cp -R <SOURCE_DIR>/hnswlib ${THIRD_PARTY_LIB_DIR}/hnswlib/include/
-@@ -145,7 +136,7 @@ if (WITH_SEARCH)
+@@ -156,7 +146,7 @@ if (WITH_SEARCH)
    # No autoconf/cmake/install in upstream Makefile; manual install copy.
    add_third_party(
      stemmer
--    URL https://github.com/snowballstem/snowball/archive/refs/tags/v3.0.1.tar.gz
+-    URL https://github.com/snowballstem/snowball/archive/refs/tags/v3.1.1.tar.gz
 +    DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/stemmer/. <SOURCE_DIR>
      BUILD_IN_SOURCE 1
      CONFIGURE_COMMAND echo skip
      BUILD_COMMAND ${DFLY_TOOLS_MAKE} -j4 CFLAGS=-O3\ -fPIC libstemmer.a
-@@ -159,21 +150,20 @@ endif()
+@@ -170,21 +160,20 @@ endif()
  
  add_third_party(
    fast_float
--  URL https://github.com/fastfloat/fast_float/archive/refs/tags/v5.2.0.tar.gz
+-  URL https://github.com/fastfloat/fast_float/archive/refs/tags/v8.3.0.tar.gz
 +  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/fast_float/. <SOURCE_DIR>
    LIB "none"
  )
@@ -120,7 +118,7 @@ index 5a98540..1c5ab6d 100644
  add_third_party(
    hdr_histogram
 -  GIT_REPOSITORY https://github.com/HdrHistogram/HdrHistogram_c/
--  GIT_TAG 652d51bcc36744fd1a6debfeb1a8a5f58b14022c
+-  GIT_TAG 0.12.0
 +  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/hdr_histogram/. <SOURCE_DIR>
    CMAKE_PASS_FLAGS "-DHDR_LOG_REQUIRED=OFF -DHDR_HISTOGRAM_BUILD_PROGRAMS=OFF
                      -DHDR_HISTOGRAM_INSTALL_SHARED=OFF"
diff --git a/pkgs/by-name/dr/dragonflydb/helio-third-party.patch b/pkgs/by-name/dr/dragonflydb/helio-third-party.patch
index 74d91bfe5210..bc8751b23d87 100644
--- a/pkgs/by-name/dr/dragonflydb/helio-third-party.patch
+++ b/pkgs/by-name/dr/dragonflydb/helio-third-party.patch
@@ -1,26 +1,12 @@
 diff --git a/helio/cmake/third_party.cmake b/helio/cmake/third_party.cmake
-index 6cad93a..409e45f 100644
+index 050b6b0..471ea05 100644
 --- a/helio/cmake/third_party.cmake
 +++ b/helio/cmake/third_party.cmake
-@@ -189,24 +189,9 @@ function(download_and_validate url file out_status)
-   set(${out_status} "${st}" PARENT_SCOPE)
- endfunction()
- 
--if(NOT EXISTS "${GTEST_TARBALL}")
--  download_and_validate("${GTEST_RELEASE_URL}" "${GTEST_TARBALL}" st1)
--  list(GET st1 0 rc1)
--  if(NOT rc1 EQUAL 0)
--    file(REMOVE "${GTEST_TARBALL}")
--    message(STATUS "Primary download failed: ${st1}. Trying archive URL...")
--    download_and_validate("${GTEST_ARCHIVE_URL}" "${GTEST_TARBALL}" st2)
--    list(GET st2 0 rc2)
--    if(NOT rc2 EQUAL 0)
--      file(REMOVE "${GTEST_TARBALL}")
--      message(FATAL_ERROR "Failed to download googletest.\nRelease: ${st1}\nArchive: ${st2}")
--    endif()
--  endif()
--endif()
--
+@@ -233,10 +233,9 @@ set(GTEST_ARCHIVE_URL "https://github.com/google/googletest/archive/v${GTEST_VER
+ set(GTEST_TARBALL "${CMAKE_BINARY_DIR}/googletest-${GTEST_VERSION}.tar.gz")
+ 
+ # Fetch googletest with retry policy (with archive URL fallback).
+-fetch_tarball_with_retry(googletest "${GTEST_RELEASE_URL}" "${GTEST_TARBALL}" "${GTEST_ARCHIVE_URL}")
  FetchContent_Declare(
    gtest
 -  URL "${GTEST_TARBALL}"
@@ -28,25 +14,33 @@ index 6cad93a..409e45f 100644
  )
  
  FetchContent_GetProperties(gtest)
-@@ -217,7 +202,7 @@ endif ()
+@@ -248,11 +247,10 @@ endif ()
+ # Fetch benchmark with retry policy
+ set(BENCHMARK_URL https://github.com/google/benchmark/archive/v1.9.5.tar.gz)
+ set(BENCHMARK_TARBALL "${CMAKE_BINARY_DIR}/benchmark-1.9.5.tar.gz")
+-fetch_tarball_with_retry(benchmark "${BENCHMARK_URL}" "${BENCHMARK_TARBALL}")
  
  FetchContent_Declare(
    benchmark
--  URL https://github.com/google/benchmark/archive/v1.9.5.tar.gz
+-  URL "${BENCHMARK_TARBALL}"
 +  DOWNLOAD_COMMAND true
  )
  
  FetchContent_GetProperties(benchmark)
-@@ -236,7 +221,7 @@ endif ()
+@@ -271,11 +269,10 @@ endif ()
+ # Fetch abseil with retry policy
+ set(ABSEIL_URL https://github.com/abseil/abseil-cpp/releases/download/20250512.1/abseil-cpp-20250512.1.tar.gz)
+ set(ABSEIL_TARBALL "${CMAKE_BINARY_DIR}/abseil-cpp-20250512.1.tar.gz")
+-fetch_tarball_with_retry(abseil-cpp "${ABSEIL_URL}" "${ABSEIL_TARBALL}")
  
  FetchContent_Declare(
    abseil_cpp
--  URL https://github.com/abseil/abseil-cpp/releases/download/20250512.1/abseil-cpp-20250512.1.tar.gz
+-  URL "${ABSEIL_TARBALL}"
 +  DOWNLOAD_COMMAND true
    PATCH_COMMAND patch -p1 < "${CMAKE_CURRENT_LIST_DIR}/../patches/abseil-20250512.1.patch"
    COMMAND patch -p1 < "${CMAKE_CURRENT_LIST_DIR}/../patches/abseil-gcc-undefined-sanitizer-compilation-fix.patch"
  )
-@@ -263,11 +248,7 @@ if (LEGACY_GLOG)
+@@ -302,11 +299,7 @@ if (LEGACY_GLOG)
  
    FetchContent_Declare(
      glog
@@ -59,7 +53,7 @@ index 6cad93a..409e45f 100644
    )
  
    FetchContent_GetProperties(glog)
-@@ -337,7 +318,7 @@ if (WITH_GPERF)
+@@ -376,7 +369,7 @@ if (WITH_GPERF)
  
    add_third_party(
      gperf
@@ -68,7 +62,7 @@ index 6cad93a..409e45f 100644
  
      # GIT_SHALLOW TRUE
      # Remove building the unneeded programs (they fail on macos)
-@@ -367,7 +348,7 @@ endif()
+@@ -406,7 +399,7 @@ endif()
  
  add_third_party(
    xxhash
@@ -77,7 +71,7 @@ index 6cad93a..409e45f 100644
  
    # A bug in xxhash 0.8.1 that searches for a file that doesn't exist
    PATCH_COMMAND touch <SOURCE_DIR>/xxhsum.1
-@@ -378,7 +359,7 @@ add_third_party(
+@@ -417,7 +410,7 @@ add_third_party(
  
  add_third_party(
    uring
@@ -86,7 +80,7 @@ index 6cad93a..409e45f 100644
  
    CONFIGURE_COMMAND <SOURCE_DIR>/configure --prefix=${THIRD_PARTY_LIB_DIR}/uring
    BUILD_COMMAND make -C src
-@@ -387,12 +368,12 @@ add_third_party(
+@@ -426,12 +419,12 @@ add_third_party(
  
  add_third_party(
    pugixml
@@ -101,7 +95,7 @@ index 6cad93a..409e45f 100644
  
    if (OPENSSL_CRYPTO_LIBRARY AND OPENSSL_INCLUDE_DIR)
      string(APPEND AWS_CMAKE_PASS_FLAGS " -Dcrypto_LIBRARY=${OPENSSL_CRYPTO_LIBRARY} -Dcrypto_INCLUDE_DIR=${OPENSSL_INCLUDE_DIR}")
-@@ -410,10 +391,7 @@ if (WITH_AWS)
+@@ -449,10 +442,7 @@ if (WITH_AWS)
  
    add_third_party(
      aws
@@ -113,7 +107,7 @@ index 6cad93a..409e45f 100644
      PATCH_COMMAND "${AWS_PATCH_COMMAND}"
      CMAKE_PASS_FLAGS "${AWS_CMAKE_PASS_FLAGS}"
      LIB libaws-cpp-sdk-s3.a libaws-cpp-sdk-core.a libaws-crt-cpp.a libaws-c-mqtt.a libaws-c-event-stream.a libaws-c-s3.a libaws-c-auth.a  libaws-c-http.a libaws-c-io.a libs2n.a libaws-c-compression.a libaws-c-cal.a libaws-c-sdkutils.a libaws-checksums.a libaws-c-common.a
-@@ -422,8 +400,7 @@ endif()
+@@ -461,8 +451,7 @@ endif()
  
  add_third_party(
    rapidjson
@@ -123,7 +117,7 @@ index 6cad93a..409e45f 100644
    CMAKE_PASS_FLAGS "-DRAPIDJSON_BUILD_TESTS=OFF -DRAPIDJSON_BUILD_EXAMPLES=OFF \
                      -DRAPIDJSON_BUILD_DOC=OFF -DCMAKE_POLICY_VERSION_MINIMUM=3.5"
    LIB "none"
-@@ -431,14 +408,14 @@ add_third_party(
+@@ -470,14 +459,14 @@ add_third_party(
  
  add_third_party(
    cares
@@ -140,7 +134,7 @@ index 6cad93a..409e45f 100644
    SOURCE_SUBDIR "build/cmake"
  
    # for debug pass : "CFLAGS=-fPIC -O0 -ggdb"
-@@ -447,8 +424,7 @@ add_third_party(
+@@ -486,8 +475,7 @@ add_third_party(
  
  add_third_party(
    expected
diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
index ca8d91024706..213a829b05d0 100644
--- a/pkgs/by-name/dr/dragonflydb/package.nix
+++ b/pkgs/by-name/dr/dragonflydb/package.nix
@@ -6,7 +6,6 @@
   # Dependencies
   c-ares,
   croncpp,
-  double-conversion,
   expected-lite,
   fast-float,
   flatbuffers_23,
@@ -14,6 +13,7 @@
   gperftools,
   gtest,
   hdrhistogram_c,
+  libstemmer,
   liburing,
   lz4,
   pcre2,
@@ -55,13 +55,13 @@
 
 let
   pname = "dragonflydb";
-  version = "1.39.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "dragonflydb";
     repo = "dragonfly";
     tag = "v${version}";
-    hash = "sha256-vLuuf3fVdVzcd06bafGiLtION6IwTnspiIJmZF9tUGg=";
+    hash = "sha256-AOSsOLsLL94Q3Nq3Xce7uXLSsSrVVM51rpcyXU6ZEpU=";
     fetchSubmodules = true;
   };
 
@@ -83,10 +83,18 @@ let
     fetchSubmodules = true;
   };
 
+  dragonbox = fetchFromGitHub {
+    owner = "jk-jeon";
+    repo = "dragonbox";
+    rev = "beeeef91cf6fef89a4d4ba5e95d47ca64ccb3a44";
+    hash = "sha256-j6swuGgYGfiFcK3iqd4EKTeU92rZHKTbF5T1fcak/ko=";
+  };
+
   glog-absl = fetchFromGitHub {
     owner = "romange";
     repo = "glog";
-    rev = "Absl";
+    # Head of the Absl branch
+    rev = "a73c809385d17c37030838fe529a9f0713490502";
     hash = "sha256-68Hx3kIPgyMSdHCUpYr68Cw8V4Umtyd+4VLZc3zUb1s=";
   };
 
@@ -113,20 +121,11 @@ let
     hash = "sha256-uLNe+hLihu4wMW/wstGnYdPa2bGPC5UiNE+VyNIYY2c=";
   };
 
-  mimalloc224 = fetchFromGitHub {
+  mimalloc252 = fetchFromGitHub {
     owner = "microsoft";
     repo = "mimalloc";
-    tag = "v2.2.4";
-    hash = "sha256-+8xZT+mVEqlqabQc+1buVH/X6FZxvCd0rWMyjPu9i4o=";
-  };
-
-  # nixpkgs' libstemmer is older than the snowball release dragonfly's search
-  # module builds against, so the source is pinned and built in-tree here.
-  snowball-stemmer = fetchFromGitHub {
-    owner = "snowballstem";
-    repo = "snowball";
-    tag = "v3.0.1";
-    hash = "sha256-QPIPePddUqwpa0YMn0E7H9GZj3s2bEkJzZdXlrHeZbo=";
+    tag = "v2.5.2";
+    hash = "sha256-8tNsamwZi9CqxFXPwj0KVej7uhvG4Ih9YYzzsJyyDuU=";
   };
 
   withUnwind = !stdenv.targetPlatform.isAarch64;
@@ -160,7 +159,7 @@ stdenv.mkDerivation {
 
     # Copy add_third_party dependencies to deps-nixpkgs
     cp -r --no-preserve=mode,ownership ${croncpp.src} build/deps-nixpkgs/croncpp
-    cp -r --no-preserve=mode,ownership ${double-conversion.src} build/deps-nixpkgs/dconv
+    cp -r --no-preserve=mode,ownership ${dragonbox} build/deps-nixpkgs/dragonbox
     cp -r --no-preserve=mode,ownership ${expected-lite.src} build/deps-nixpkgs/expected
     cp -r --no-preserve=mode,ownership ${fast-float.src} build/deps-nixpkgs/fast_float
     cp -r --no-preserve=mode,ownership ${flatbuffers_23.src} build/deps-nixpkgs/flatbuffers
@@ -169,7 +168,7 @@ stdenv.mkDerivation {
     cp -r --no-preserve=mode,ownership ${liburing.src} build/deps-nixpkgs/uring
     cp -r --no-preserve=mode,ownership ${lua-dragonfly} build/deps-nixpkgs/lua
     cp -r --no-preserve=mode,ownership ${lz4.src} build/deps-nixpkgs/lz4
-    cp -r --no-preserve=mode,ownership ${mimalloc224} build/deps-nixpkgs/mimalloc224
+    cp -r --no-preserve=mode,ownership ${mimalloc252} build/deps-nixpkgs/mimalloc252
     cp -r --no-preserve=mode,ownership ${rapidjson.src} build/deps-nixpkgs/rapidjson
     cp -r --no-preserve=mode,ownership ${pugixml.src} build/deps-nixpkgs/pugixml
     cp -r --no-preserve=mode,ownership ${re-flex.src} build/deps-nixpkgs/reflex
@@ -202,7 +201,7 @@ stdenv.mkDerivation {
       if withSearch then
         ''
           cp -r --no-preserve=mode,ownership ${hnswlib-dragonfly} build/deps-nixpkgs/hnswlib
-          cp -r --no-preserve=mode,ownership ${snowball-stemmer} build/deps-nixpkgs/stemmer
+          cp -r --no-preserve=mode,ownership ${libstemmer.src} build/deps-nixpkgs/stemmer
           cp -r --no-preserve=mode,ownership ${uni-algo.src} build/deps-nixpkgs/uni-algo
         ''
       else
@@ -276,7 +275,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Modern replacement for Redis and Memcached";
     homepage = "https://dragonflydb.io/";
-    license = lib.licenses.bsl11;
+    license = lib.licenses.dsal;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       typedrat
