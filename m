From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/67] rocmPackages_10.rocprim: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:01 +0000
Message-ID: <598757.patch.ba26ac3ef4de@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/ba26ac3ef4ded0abafd46aa3697a504196894554
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130501.PK-ax6LlBw8KqUCVekc4eE0UlBTfOwAaUNkYf9qe9cU@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../10/rocprim/0001-fix-amd-smi-lookup.patch  | 27 +++++++++++++++
 .../rocm-modules/10/rocprim/default.nix       | 33 ++++++++++++++++---
 3 files changed, 57 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/rocprim/0001-fix-amd-smi-lookup.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 57e2c88d5cb2..42bec5e97ce5 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -108,7 +108,7 @@ let
 
       #rocr-debug-agent = self.callPackage ./rocr-debug-agent { };
 
-      #rocprim = self.callPackage ./rocprim { };
+      rocprim = self.callPackage ./rocprim { };
 
       #rocsparse = self.callPackage ./rocsparse { };
 
diff --git a/pkgs/development/rocm-modules/10/rocprim/0001-fix-amd-smi-lookup.patch b/pkgs/development/rocm-modules/10/rocprim/0001-fix-amd-smi-lookup.patch
new file mode 100644
index 000000000000..0323c885676d
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprim/0001-fix-amd-smi-lookup.patch
@@ -0,0 +1,27 @@
+From 6e80a940893d03959c415d1baff65b7731e3e25b Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Wed, 2 Dec 2026 15:04:16 +1100
+Subject: [PATCH] fix amd-smi lookup
+
+---
+ benchmark/CMakeLists.txt | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/benchmark/CMakeLists.txt b/benchmark/CMakeLists.txt
+index 3a8a6b3b4bf..3e8d89ca0fc 100644
+--- a/benchmark/CMakeLists.txt
++++ b/benchmark/CMakeLists.txt
+@@ -119,7 +119,9 @@ function(add_rocprim_benchmark BENCHMARK_SOURCE)
+       hip::device)
+   endif()
+ 
+-  if(WIN32)
++  find_package(amd_smi CONFIG QUIET)
++
++  if(WIN32 OR NOT TARGET amd_smi)
+     target_compile_definitions(${BENCHMARK_TARGET} PUBLIC PRIMBENCH_NO_MONITORING)
+   else()
+     target_link_libraries(${BENCHMARK_TARGET} PRIVATE amd_smi)
+-- 
+2.56.0
+
diff --git a/pkgs/development/rocm-modules/10/rocprim/default.nix b/pkgs/development/rocm-modules/10/rocprim/default.nix
index 577cbfb86201..b72250330441 100644
--- a/pkgs/development/rocm-modules/10/rocprim/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprim/default.nix
@@ -8,14 +8,19 @@
   clr,
   gtest,
   gbenchmark,
+  python3,
+  fetchpatch2,
+  amdsmi,
   buildTests ? false,
   buildBenchmarks ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
+  # for test
+  rocprim,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "rocprim";
-  version = "7.2.4";
+  pname = "rocprim${clr.gpuArchSuffix}";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -30,12 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocprim"
       "shared"
     ];
-    hash = "sha256-e0mZ27OXyblcnXQGv2ex/CvWx9smw6nBbHZIijj7lP8=";
+    hash = "sha256-/gJGCykUvowsXGmwUCljzvLDaaLMczsLCKxQIIjNzKI=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocprim";
 
@@ -48,11 +53,27 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optionals buildTests [
       gtest
+      python3
+      python3.pkgs.pyyaml
     ]
     ++ lib.optionals buildBenchmarks [
       gbenchmark
+      amdsmi
     ];
 
+  patches = lib.optionals buildTests [
+    # should be removalable during 10.3
+    (fetchpatch2 {
+      name = "rocm-libraries pr 14753 - guard int128 for gcc 16";
+      url = "https://github.com/ROCm/rocm-libraries/commit/2474983bf1b3b928c362b795306896c5354ca443.patch?full_index=1";
+      hash = "sha256-VdXzqP1Z/SHPNCGjnpnENPcgfbFWmu5NN5Vu/FsE/s0=";
+      stripLen = 2;
+    })
+  ]
+  ++ lib.optionals buildBenchmarks [
+    ./0001-fix-amd-smi-lookup.patch
+  ];
+
   cmakeFlags = [
     "-DHIP_CXX_COMPILER=amdclang++"
     # Manually define CMAKE_INSTALL_<DIR>
@@ -86,6 +107,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.rocprimTested = rocprim.override {
+    buildTests = true;
+    buildBenchmarks = true;
+  };
 
   meta = {
     description = "ROCm parallel primitives";
