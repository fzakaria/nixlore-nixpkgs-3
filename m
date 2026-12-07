From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/67] rocmPackages_10.hipsparse: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:33 +0000
Message-ID: <598757.patch.8f9881f02095@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/8f9881f020950bc6eefa12be01392577d246b55b
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130533.2AhIjs1dMpyKszkJpj6Nd_66OQOotP8_KwGTi8mEaIw@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/hipsparse/default.nix     | 35 ++++++++++++++-----
 2 files changed, 27 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index b7bb0c8da2cc..4d74bfa4a899 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -130,7 +130,7 @@ let
 
       hipcub = self.callPackage ./hipcub { };
 
-      #hipsparse = self.callPackage ./hipsparse { };
+      hipsparse = self.callPackage ./hipsparse { };
 
       hipfort = self.callPackage ./hipfort { };
 
diff --git a/pkgs/development/rocm-modules/10/hipsparse/default.nix b/pkgs/development/rocm-modules/10/hipsparse/default.nix
index 7057fb8ceb5b..671d606069aa 100644
--- a/pkgs/development/rocm-modules/10/hipsparse/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsparse/default.nix
@@ -10,16 +10,19 @@
   gfortran,
   gtest,
   openmp,
+  python3,
   buildTests ? false,
   buildBenchmarks ? false,
   buildSamples ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
+  # for tests
+  hipsparse,
 }:
 
 # This can also use cuSPARSE as a backend instead of rocSPARSE
 stdenv.mkDerivation (finalAttrs: {
-  pname = "hipsparse";
-  version = "7.2.4";
+  pname = "hipsparse${clr.gpuArchSuffix}";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -27,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals buildTests [
     "test"
   ]
+  ++ lib.optionals buildBenchmarks [
+    "benchmark"
+  ]
   ++ lib.optionals buildSamples [
     "sample"
   ];
@@ -34,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipsparse"
       "shared"
     ];
-    hash = "sha256-E1chG+giFtf02fjutoV4yM2XvrQKjgXRSvxs0NBBkvI=";
+    hash = "sha256-dipHvxi2urrTAAGYI+V8ueLJ81Lsg9Y1iqi8NQ6+6dI=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipsparse";
 
@@ -52,9 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     rocsparse
+    python3
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
     gtest
+    python3.pkgs.pyyaml
   ]
   ++ lib.optionals (buildTests || buildSamples) [
     openmp
@@ -72,6 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (gpuTargets != [ ]) [
     "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
+  ]
+  ++ lib.optionals buildTests [
+     "-DCMAKE_MATRICES_DIR=matrices"
   ];
 
   # We have to manually generate the matrices
@@ -110,17 +121,19 @@ stdenv.mkDerivation (finalAttrs: {
       deps/mtx2csr matrices/$mat.mtx matrices/$mat.bin
       unlink matrices/$mat.mtx
     done
-
-    substituteInPlace clients/tests/CMakeLists.txt \
-      --replace "\''${PROJECT_BINARY_DIR}/matrices" "/build/source/matrices"
   '';
 
   postInstall =
     lib.optionalString buildTests ''
       mkdir -p $test/bin
+      mv $out/bin/hipsparse $test/bin
       mv $out/bin/hipsparse-test $test/bin
-      mv /build/source/matrices $test
-      rmdir $out/bin
+      mv $out/bin/hipsparse_mtx2csr $test/bin
+      mv /build/source/projects/hipsparse/matrices $test
+    ''
+    + lib.optionalString buildBenchmarks ''
+      mkdir -p $benchmark/bin
+      mv $out/bin/hipsparse-bench $test/bin
     ''
     + lib.optionalString buildSamples ''
       mkdir -p $sample/bin
@@ -134,9 +147,13 @@ stdenv.mkDerivation (finalAttrs: {
           ]
         )
       } $sample/bin/example_*
+    ''
+    + lib.optionalString (buildTests || buildBenchmarks) ''
+      rmdir $out/bin
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.hipsparseTested = hipsparse.override{ buildTests = true; buildBenchmarks = true; buildSamples = true; };
 
   meta = {
     description = "ROCm SPARSE marshalling library";
