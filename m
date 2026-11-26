From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] brlcad: fix cuda build
Date: Thu, 26 Nov 2026 14:41:02 +0000
Message-ID: <593662.patch.9ab9a71c4008@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/9ab9a71c4008b2ca51b24f8cf0bde1bc4428e3c9
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144102.Iuyx_5LiuqgYXSKEdRu3llTX0gPF7q_1XvJ3PZl9dX8@z>

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/br/brlcad/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
index 959372e358fd..c38669e82224 100644
--- a/pkgs/by-name/br/brlcad/package.nix
+++ b/pkgs/by-name/br/brlcad/package.nix
@@ -39,9 +39,14 @@
   writableTmpDirAsHomeHook,
 
   # build options
+  config,
   enableQt ? false,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
 }:
 let
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+
   bext = fetchFromGitHub {
     owner = "BRL-CAD";
     repo = "bext";
@@ -107,7 +112,7 @@ let
   };
 in
 
-stdenv.mkDerivation (finalAttrs: {
+effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "brlcad";
   version = "7.44.0";
 
@@ -188,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
         build/bext/tkhtml/tkhtml/CMake/FindTCL.cmake
     ''
     # remove failing tests
-    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+    + lib.optionalString effectiveStdenv.hostPlatform.isAarch64 ''
       substituteInPlace src/libbu/tests/CMakeLists.txt \
         --replace-fail \
           "brlcad_add_test(NAME bu_color_to_rgb_floats_1 COMMAND bu_test test_color 4 192,78,214)" \
@@ -197,7 +202,7 @@ stdenv.mkDerivation (finalAttrs: {
     # This test opens 16k mapped files from every CPU, each open being a linear scan
     # under one global semaphore, so its runtime explodes on many-core machines and
     # blows past ctest's 1500s default timeout on our 80-core aarch64 builders.
-    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+    + lib.optionalString effectiveStdenv.hostPlatform.isAarch64 ''
       substituteInPlace src/libbu/tests/CMakeLists.txt \
         --replace-fail \
           "brlcad_add_test(NAME bu_mappedfile_parallel_16384 COMMAND bu_test test_mappedfile 2 16384)" \
@@ -213,6 +218,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableQt [
     qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
   ];
 
   buildInputs = [
@@ -240,6 +248,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableQt [
     qt6.qtbase
     qt6.qtsvg
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
   ];
 
   cmakeFlags = [
@@ -250,7 +261,7 @@ stdenv.mkDerivation (finalAttrs: {
     # target does not pull in its libbu dependency); we only ship the shared libs
     (lib.cmakeBool "BRLCAD_VALIDATE_STATIC_LINKS" false)
     (lib.cmakeFeature "GTE_INCLUDE_DIR" "${gtmathematics}/include/gtmathematics")
-    (lib.cmakeFeature "LMDB_LIBRARY" "${lmdb.out}/lib/liblmdb${stdenv.hostPlatform.extensions.sharedLibrary}")
+    (lib.cmakeFeature "LMDB_LIBRARY" "${lmdb.out}/lib/liblmdb${effectiveStdenv.hostPlatform.extensions.sharedLibrary}")
     (lib.cmakeFeature "LMDB_INCLUDE_DIR" "${lmdb.dev}/include")
     (lib.cmakeFeature "OpenCV_DIR" "${opencv}/lib/cmake/opencv4")
     (lib.cmakeFeature "STEPCODE_ROOT" "${stepcode}")
