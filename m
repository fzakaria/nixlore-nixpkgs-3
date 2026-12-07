From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/67] rocmPackages_10.hipfft: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:24 +0000
Message-ID: <598757.patch.e1fb1e396088@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/e1fb1e3960888af687c96b29f2e4b7130dd6f099
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130524.vNoVST95SH5H5Kd88-YbS_UAaf3hLZf_HWVQMTnZjRs@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/hipfft/default.nix        | 24 +++++++++++++------
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 34718c0bc0dc..0367c7e03217 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -131,7 +131,7 @@ let
 
       hipfort = self.callPackage ./hipfort { };
 
-      #hipfft = self.callPackage ./hipfft { };
+      hipfft = self.callPackage ./hipfft { };
 
       hiprt = self.callPackage ./hiprt { };
 
diff --git a/pkgs/development/rocm-modules/10/hipfft/default.nix b/pkgs/development/rocm-modules/10/hipfft/default.nix
index 62c98375d029..b3912b8456a1 100644
--- a/pkgs/development/rocm-modules/10/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/10/hipfft/default.nix
@@ -12,16 +12,21 @@
   fftw,
   fftwFloat,
   openmp,
+  python3,
+  hiprand,
+  rocrand,
   buildTests ? false,
   buildBenchmarks ? false,
   buildSamples ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
+  # for tests
+  hipfft,
 }:
 
 # Can also use cuFFT
 stdenv.mkDerivation (finalAttrs: {
-  pname = "hipfft";
-  version = "7.2.4";
+  pname = "hipfft${clr.gpuArchSuffix}";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -39,13 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipfft"
       "shared"
     ];
     fetchSubmodules = true;
-    hash = "sha256-EtxZuxBPx6trTN9iC7uri2+UR0Eolp919Ry4U1PEqNA=";
+    hash = "sha256-Tm7TFVXAdhgA4n2xZYB48R2RtqVAk+ti4PXNt4YF7aU=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipfft";
 
@@ -64,6 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
     fftw
     fftwFloat
     openmp
+    python3
+    python3.pkgs.pyyaml
+    hiprand
+    rocrand
   ];
 
   cmakeFlags = [
@@ -71,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_CXX_COMPILER=hipcc"
     "-DCMAKE_MODULE_PATH=${clr}/lib/cmake/hip"
     "-DHIP_ROOT_DIR=${clr}"
-    "-DHIP_PATH=${clr}"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     "-DCMAKE_INSTALL_BINDIR=bin"
@@ -79,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
   ]
   ++ lib.optionals (gpuTargets != [ ]) [
-    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
+    "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
   ]
   ++ lib.optionals buildTests [
     "-DBUILD_CLIENTS_TESTS=ON"
@@ -95,10 +103,11 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString buildTests ''
       mkdir -p $test/bin
       mv $out/bin/hipfft-test $test/bin
+      mv $out/bin/hipfft $test/bin
     ''
     + lib.optionalString buildBenchmarks ''
       mkdir -p $benchmark/bin
-      mv $out/bin/hipfft-rider $benchmark/bin
+      mv $out/bin/hipfft-bench $benchmark/bin
     ''
     + lib.optionalString buildSamples ''
       mkdir -p $sample/bin
@@ -110,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.hipfftTested = hipfft.override{ buildTests = true; buildBenchmarks = true; buildSamples = true; };
 
   meta = {
     description = "FFT marshalling library";
