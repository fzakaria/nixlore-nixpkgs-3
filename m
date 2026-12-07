From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/67] rocmPackages_10.rocrand: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:04 +0000
Message-ID: <598757.patch.7fb5a36ae3f5@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/7fb5a36ae3f52a0ff323b64d221f501773ae4532
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130504.RSzEnICXqg68rCKwooAc8btB-6FZz5x2X-UfwF8F2Nk@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../10/rocrand/0001-fix-amd-smi-lookup.patch  | 27 +++++++++++++++++++
 .../rocm-modules/10/rocrand/default.nix       | 13 ++++++---
 3 files changed, 38 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/rocrand/0001-fix-amd-smi-lookup.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 97dc1e63a403..50772e18b3ff 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -114,7 +114,7 @@ let
 
       #rocthrust = self.callPackage ./rocthrust { };
 
-      #rocrand = self.callPackage ./rocrand { };
+      rocrand = self.callPackage ./rocrand { };
 
       #hiprand = self.callPackage ./hiprand { };
 
diff --git a/pkgs/development/rocm-modules/10/rocrand/0001-fix-amd-smi-lookup.patch b/pkgs/development/rocm-modules/10/rocrand/0001-fix-amd-smi-lookup.patch
new file mode 100644
index 000000000000..94eab27d5443
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocrand/0001-fix-amd-smi-lookup.patch
@@ -0,0 +1,27 @@
+From 0ce6f10ad75d0f3cb0e08ea8ed6af05ba659207d Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Wed, 2 Dec 2026 15:12:52 +1100
+Subject: [PATCH] fix amd-smi lookup
+
+---
+ benchmark/CMakeLists.txt | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/benchmark/CMakeLists.txt b/benchmark/CMakeLists.txt
+index f3cea0ad533..2c6544f314a 100644
+--- a/benchmark/CMakeLists.txt
++++ b/benchmark/CMakeLists.txt
+@@ -63,7 +63,9 @@ function(add_benchmark benchmark_src)
+   target_compile_definitions(${BENCHMARK_TARGET} PUBLIC BRANCH_NAME="${BRANCH_NAME}")
+   target_compile_definitions(${BENCHMARK_TARGET} PUBLIC COMMIT_HASH="${COMMIT_HASH}")
+ 
+-  if(WIN32)
++  find_package(amd_smi CONFIG QUIET)
++
++  if(WIN32 OR NOT TARGET amd_smi)
+     target_compile_definitions(${BENCHMARK_TARGET} PRIVATE PRIMBENCH_NO_MONITORING)
+   elseif(HIP_COMPILER STREQUAL "nvcc")
+     target_link_libraries(${BENCHMARK_TARGET} PRIVATE nvidia-ml)
+-- 
+2.56.0
+
diff --git a/pkgs/development/rocm-modules/10/rocrand/default.nix b/pkgs/development/rocm-modules/10/rocrand/default.nix
index cefff33fafd6..41fc309ba859 100644
--- a/pkgs/development/rocm-modules/10/rocrand/default.nix
+++ b/pkgs/development/rocm-modules/10/rocrand/default.nix
@@ -11,11 +11,13 @@
   buildTests ? false,
   buildBenchmarks ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
+  # for tests
+  rocrand,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocrand${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -30,15 +32,19 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocrand"
       "shared"
     ];
-    hash = "sha256-tl++h7LSEXf0jWe007+RIRwYHdB6TKPDpzipj1Emew8=";
+    hash = "sha256-cx3QEJQ1ebWvzRPcsK8fk9Nc37frtD9GS+ndOqVnts4=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocrand";
 
+  patches = lib.optionals buildBenchmarks [
+    ./0001-fix-amd-smi-lookup.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -87,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.rocrandTested = rocrand.override{ buildTests = true; buildBenchmarks = true; };
 
   meta = {
     description = "Generate pseudo-random and quasi-random numbers";
