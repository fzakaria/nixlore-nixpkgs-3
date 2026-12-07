From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/67] rocmPackages_10.rocthrust: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:10 +0000
Message-ID: <598757.patch.7adb6af948d4@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/7adb6af948d4df1a3ad94861cfba1568d2f6938a
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130510.itASSMAc4kA23RWwOjhw-ZOlHV9NbbweUppeYa_s9dE@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/rocthrust/default.nix     | 21 ++++++++++++++-----
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index c071c280c281..37232a275bd7 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -112,7 +112,7 @@ let
 
       #rocsparse = self.callPackage ./rocsparse { };
 
-      #rocthrust = self.callPackage ./rocthrust { };
+      rocthrust = self.callPackage ./rocthrust { };
 
       rocrand = self.callPackage ./rocrand { };
 
diff --git a/pkgs/development/rocm-modules/10/rocthrust/default.nix b/pkgs/development/rocm-modules/10/rocthrust/default.nix
index 653498cb8565..3a511c8d4744 100644
--- a/pkgs/development/rocm-modules/10/rocthrust/default.nix
+++ b/pkgs/development/rocm-modules/10/rocthrust/default.nix
@@ -8,14 +8,19 @@
   rocprim,
   clr,
   gtest,
+  sqlite,
+  gbenchmark,
+  rocrand,
   buildTests ? false,
   buildBenchmarks ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
+  # for tests
+  rocthrust,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "rocthrust";
-  version = "7.2.4";
+  pname = "rocthrust${clr.gpuArchSuffix}";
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
       "projects/rocthrust"
       "shared"
     ];
-    hash = "sha256-wHEgpmBZCYtvp+OyebrRyfoFz3WQyKWfHPrdzQVL8lY=";
+    hash = "sha256-C2jS7pCwjhmArhNgY6unYcdZ5OA04nzRjt1f93DAbp8=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocthrust";
 
@@ -48,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optionals buildTests [
     gtest
+    sqlite
+  ] ++ lib.optionals buildBenchmarks [
+    gbenchmark
+    rocrand
   ];
 
   cmakeFlags = [
@@ -63,9 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals buildTests [
     "-DBUILD_TEST=ON"
+    "-DSQLITE_USE_SYSTEM_PACKAGE=ON"
   ]
   ++ lib.optionals buildBenchmarks [
-    "-DBUILD_BENCHMARKS=ON"
+    "-DBUILD_BENCHMARK=ON"
   ];
 
   postInstall =
@@ -82,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.rocthrustTested = rocthrust.override{ buildTests = true; buildBenchmarks = true; };
 
   meta = {
     description = "ROCm parallel algorithm library";
