From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/67] rocmPackages_10.hipsolver: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:37 +0000
Message-ID: <598757.patch.b6425f3bb9b8@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/b6425f3bb9b84883218861893bf0a074782d3c90
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130537.7Vv3fN8VwccSmxnmTSQzhdjbx0kYq5y8GsnCk-95yO0@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/hipsolver/default.nix     | 46 +++++++++++++------
 2 files changed, 32 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index bce9a004f87c..f99c33374c09 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -159,7 +159,7 @@ let
         buildRockCompiler = true;
       };
 
-      #hipsolver = self.callPackage ./hipsolver { };
+      hipsolver = self.callPackage ./hipsolver { };
 
       hipblas-common = self.callPackage ./hipblas-common { };
 
diff --git a/pkgs/development/rocm-modules/10/hipsolver/default.nix b/pkgs/development/rocm-modules/10/hipsolver/default.nix
index c0f548bf7d1e..f4e2bf10480c 100644
--- a/pkgs/development/rocm-modules/10/hipsolver/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsolver/default.nix
@@ -10,18 +10,22 @@
   rocblas,
   rocsolver,
   rocsparse,
+  hipsparse,
   suitesparse,
   gtest,
-  lapack-reference,
+  blas,
+  lapack,
   buildTests ? false,
   buildBenchmarks ? false,
   buildSamples ? false,
+  # for tests
+  hipsolver,
 }:
 
 # Can also use cuSOLVER
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsolver";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -39,12 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipsolver"
       "shared"
     ];
-    hash = "sha256-ts5wuXHoBFZ1WMAk8Ir5cucP75G0SMOWmn3FEH04ZEQ=";
+    hash = "sha256-E9WxBfJ5CUCgDdIF05Uy80HfId+ZJSxG5k51jaWNyEw=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipsolver";
 
@@ -56,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    blas
+    lapack
     rocblas
     rocsolver
     rocsparse
@@ -63,33 +69,42 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals buildTests [
     gtest
-  ]
-  ++ lib.optionals (buildTests || buildBenchmarks) [
-    lapack-reference
+    hipsparse
+    clr
   ];
 
+  env = lib.optionalAttrs buildTests {
+    # fix missing includes in tests
+    ROCM_PATH = "${clr}";
+    CFLAGS = "-isystem ${clr}/include";
+    CXXFLAGS = "-isystem ${clr}/include";
+  };
+
   cmakeFlags = [
-    "-DCMAKE_CXX_COMPILER=hipcc"
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "hipcc")
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DBUILD_WITH_SPARSE=OFF" # FIXME: broken - can't find suitesparse/cholmod, looks fixed in master
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    # use system lapack
+    (lib.cmakeFeature "HIPSOLVER_INTERNAL_LAPACK_BUILD" "OFF")
+    (lib.cmakeFeature "HIPSOLVER_FIND_PACKAGE_LAPACK_CONFIG" "OFF")
   ]
   ++ lib.optionals buildTests [
-    "-DBUILD_CLIENTS_TESTS=ON"
+    (lib.cmakeFeature "BUILD_CLIENTS_TESTS" "ON")
   ]
   ++ lib.optionals buildBenchmarks [
-    "-DBUILD_CLIENTS_BENCHMARKS=ON"
+    (lib.cmakeFeature "BUILD_CLIENTS_BENCHMARKS" "ON")
   ]
   ++ lib.optionals buildSamples [
-    "-DBUILD_CLIENTS_SAMPLES=ON"
+    (lib.cmakeFeature "BUILD_CLIENTS_SAMPLES" "ON")
   ];
 
   postInstall =
     lib.optionalString buildTests ''
       mkdir -p $test/bin
+      mv $out/bin/hipsolver $test/bin
       mv $out/bin/hipsolver-test $test/bin
     ''
     + lib.optionalString buildBenchmarks ''
@@ -106,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.hipsolverTested = hipsolver.override{ buildTests = true; buildBenchmarks = true; buildSamples = true; };
 
   meta = {
     description = "ROCm SOLVER marshalling library";
