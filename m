From: "Jonathan del Strother" <me@delstrother.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manticoresearch: 15.1.0 -> 32.1.3 (#602803)
Date: Tue, 15 Dec 2026 14:57:20 +0000
Message-ID: <602803.patch.aeb01d975e67@nixpkgs.nixlore.dev>
In-Reply-To: <602803@nixpkgs.nixlore.dev>
References: <602803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602803/commits/aeb01d975e67e6f16aa0ff988b9b487cfd0a5d73
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../manticoresearch/cctz-cmake-policy.patch   |  9 -----
 pkgs/by-name/ma/manticoresearch/columnar.nix  | 35 +++++++------------
 .../by-name/ma/manticoresearch/columnar.patch | 33 -----------------
 pkgs/by-name/ma/manticoresearch/package.nix   | 20 ++++++-----
 4 files changed, 23 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/ma/manticoresearch/cctz-cmake-policy.patch
 delete mode 100644 pkgs/by-name/ma/manticoresearch/columnar.patch

diff --git a/pkgs/by-name/ma/manticoresearch/cctz-cmake-policy.patch b/pkgs/by-name/ma/manticoresearch/cctz-cmake-policy.patch
deleted file mode 100644
index 4fa323984372..000000000000
--- a/pkgs/by-name/ma/manticoresearch/cctz-cmake-policy.patch
+++ /dev/null
@@ -1,9 +0,0 @@
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,1 +1,2 @@
--cmake_minimum_required(VERSION 2.8.12)
-+# Fix the build with CMake 4
-+cmake_minimum_required(VERSION 3.5)
-
- if (POLICY CMP0025)
-   cmake_policy(SET CMP0025 NEW)
diff --git a/pkgs/by-name/ma/manticoresearch/columnar.nix b/pkgs/by-name/ma/manticoresearch/columnar.nix
index 769119a2beb2..5f3312635d08 100644
--- a/pkgs/by-name/ma/manticoresearch/columnar.nix
+++ b/pkgs/by-name/ma/manticoresearch/columnar.nix
@@ -4,32 +4,27 @@
   fetchzip,
   lib,
   pkg-config,
-  replaceVars,
   simde,
   stdenv,
 }:
 
 let
-  # Manticore fetches columnar from a tag that indicates the versions of libraries that columnar includes.
-  # (See NEED_COLUMNAR_API/NEED_SECONDARY_API/NEED_KNN_API in Manticore's cmake/GetColumnar.cmake)
-  # So this tag indicates columnar v27, secondary v18, and knn v9.
-  libraryVersion = "c27-s18-k9";
-  # If you inspect the revision that tag points to, there's also hopefully a more normal version tag too
-  numericVersion = "9.0.0";
+  # Manticore vendors columnar as a git submodule (`mcl`); this is the commit pinned by Manticore's tag.
+  columnarRev = "12f86b4299dcef1495972838b76931bf46e4426f";
   columnarSource = fetchFromGitHub {
     owner = "manticoresoftware";
     repo = "columnar";
-    tag = libraryVersion;
-    hash = "sha256-26zSdLNJkC7zYHT8sDq/2mZPRfdc9db1vIIrkaiPqFM=";
+    rev = columnarRev;
+    hash = "sha256-pIB3wqDYfs+Oppa9BATLVw6J7TnIwfxi4tXUA33QMaE=";
   };
   hnswlib = stdenv.mkDerivation (finalAttrs: {
     pname = "hnswlib";
-    version = "d7bb3bbd59220f62203012b2f649aa537cc97cdc"; # see HNSW_GITHUB in columnar's cmake/GetHNSW.cmake
+    version = "65c9db8c2c049c6d64318a137c553e06bc3deb5e"; # see HNSW_GITHUB in columnar's cmake/GetHNSW.cmake
     src = fetchFromGitHub {
       owner = "manticoresoftware";
       repo = "hnswlib";
-      rev = "d7bb3bbd59220f62203012b2f649aa537cc97cdc";
-      hash = "sha256-SDYf8J4auzqGBHqFMDFR6TVyNthCA4q6J4glcIssAJU=";
+      rev = "65c9db8c2c049c6d64318a137c553e06bc3deb5e";
+      hash = "sha256-32fML4qBYUGbo9v2MEfSHor9IMJYhGKrNfwIdXCPFLM=";
     };
     nativeBuildInputs = [
       cmake
@@ -133,12 +128,8 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "manticore-columnar";
-  version = numericVersion;
-
-  outputs = [
-    "out"
-    "dev"
-  ];
+  # The pinned commit is 2 commits after the 14.5.8 tag (and before 14.5.9)
+  version = "14.5.8-unstable-2026-11-16";
 
   src = columnarSource;
   nativeBuildInputs = [
@@ -151,17 +142,15 @@ stdenv.mkDerivation (finalAttrs: {
     streamvbyte
   ];
 
-  patches = [
-    (replaceVars ./columnar.patch {
-      version = numericVersion;
-    })
-  ];
   cmakeFlags = [
     "-DSKIP_KNN=ON" # Skip KNN & embeddings for now
   ];
   postPatch = ''
     # I've failed to get avx compiled, skip it for now.
     sed -i '/set (ADD_AVX_BUILDS 1)/d' CMakeLists.txt
+
+    # Fill in the version, as upstream's release workflow does
+    substituteInPlace CMakeLists.txt --replace-fail "project ( columnar VERSION 0.0.0 )" "project ( columnar VERSION ${lib.head (lib.splitString "-" finalAttrs.version)} )"
   '';
 
   meta = {
diff --git a/pkgs/by-name/ma/manticoresearch/columnar.patch b/pkgs/by-name/ma/manticoresearch/columnar.patch
deleted file mode 100644
index 568310ebe983..000000000000
--- a/pkgs/by-name/ma/manticoresearch/columnar.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 3bfbc5ef9043..2a25188f8f92 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -26,7 +26,7 @@ set ( CMAKE_INTERPROCEDURAL_OPTIMIZATION $ENV{CMAKE_INTERPROCEDURAL_OPTIMIZATION
- set ( _CMAKE_BUILD_TYPE ${CMAKE_BUILD_TYPE} )
- 
- # The below version is used for versioning of the package and is replaced by the version from the pack workflow
--project ( columnar VERSION 0.0.0 )
-+project ( columnar VERSION @version@ )
- 
- # sometimes CMAKE_BUILD_TYPE became set after PROJECT statement, undo it.
- if (NOT _CMAKE_BUILD_TYPE AND CMAKE_BUILD_TYPE)
-@@ -108,7 +108,7 @@ set (_includes include/manticore-columnar-api)
- target_include_directories ( columnar_api INTERFACE $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>$<INSTALL_INTERFACE:${_includes}> )
- 
- # install columnar and secondary API (only headers, no packaging, don't build anything at all)
--if (API_ONLY)
-+# if (API_ONLY)
- 	install ( TARGETS columnar_api EXPORT apiexport )
- 	install ( TARGETS secondary_api EXPORT apiexport )
- 	install ( TARGETS knn_api EXPORT apiexport )
-@@ -147,8 +147,8 @@ include(\"\${CMAKE_CURRENT_LIST_DIR}/columnar-targets.cmake\")" )
- 	install ( FILES "${CMAKE_CURRENT_BINARY_DIR}/columnar-config-version.cmake" DESTINATION "${API_CMAKE_DIR}" )
- 
- 	# finish configuration, as it is API_ONLY
--	return()
--endif ()
-+	# return()
-+# endif ()
- 
- # here we came in case of full build (i.e. columnar and/or secondary and/or knn)
- 
diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
index ae6c0c857af5..c345dd5b29ce 100644
--- a/pkgs/by-name/ma/manticoresearch/package.nix
+++ b/pkgs/by-name/ma/manticoresearch/package.nix
@@ -39,17 +39,15 @@ let
   });
   cctz = stdenv.mkDerivation {
     pname = "manticore-cctz";
-    version = "0-unstable-2024-05-08";
+    version = "0-unstable-2026-01-09";
 
     src = fetchFromGitHub {
       owner = "manticoresoftware";
       repo = "cctz";
-      rev = "cf11f758e2532161c9e21c3ec2461b0fafb15853";
-      hash = "sha256-oXn6YowOg+9jaXXSX1fggkgE9o9xZ4hlmrpdpEHot68=";
+      rev = "8ca8e325cb3d8a0b768f7530d0e31a907982c6d4";
+      hash = "sha256-+haCZNKZBKRMCn3fyX29wRrtI/YecFGZ+6l/i8xNtOk=";
     };
 
-    patches = [ ./cctz-cmake-policy.patch ];
-
     nativeBuildInputs = [ cmake ];
     cmakeBuildDir = "build_dir"; # Avoid conflicts with the pre-existing `BUILD` file on case-insensitive FS
 
@@ -84,13 +82,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "manticoresearch";
-  version = "15.1.0";
+  version = "32.1.3";
 
   src = fetchFromGitHub {
     owner = "manticoresoftware";
     repo = "manticoresearch";
     tag = finalAttrs.version;
-    hash = "sha256-ESiM2D11o1QnctDzL7WQ+usad7nvs0YSPOpZzSfYv4Y=";
+    hash = "sha256-cjpQGJoFlAYehqTHGcja/Kd7eNGIFOghUKyj7I06Bgc=";
   };
 
   nativeBuildInputs = [
@@ -103,7 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     cctz
-    columnar.dev
     croaring
     icu.dev
     libstemmer
@@ -115,6 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # Columnar is a git submodule upstream, which GitHub tarballs omit
+    cp -r ${columnar.src}/. mcl/
+    chmod -R u+w mcl
+
     sed -i 's/set ( Boost_USE_STATIC_LIBS ON )/set ( Boost_USE_STATIC_LIBS OFF )/' src/CMakeLists.txt
 
     # Skip jieba, it requires a bunch of additional dependencies
@@ -126,6 +127,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DWITH_GALERA=0"
+    # Only use columnar's API headers from the `mcl` submodule; the runtime modules are built by columnar.nix
+    "-DMCL_LOCAL_RUNTIME=OFF"
     "-DWITH_ICU=1"
     # Supply our own packages rather than letting manticore download dependencies during build
     "-DWITH_ICU_FORCE_STATIC=OFF"
@@ -144,7 +147,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/lib/systemd/system
     cp ${finalAttrs.src}/dist/deb/manticore.service.in $out/lib/systemd/system/manticore.service
     substituteInPlace $out/lib/systemd/system/manticore.service \
-      --replace-fail "@CMAKE_INSTALL_FULL_RUNSTATEDIR@" "/var/lib/manticore" \
       --replace-fail "@CMAKE_INSTALL_FULL_BINDIR@" "$out/bin" \
       --replace-fail "@CMAKE_INSTALL_FULL_SYSCONFDIR@" "$out/etc"
 
