From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/67] rocmPackages_10.rocalution: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:35 +0000
Message-ID: <598757.patch.c4af27706409@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/c4af27706409d96c600030aa71a356b91c12da3e
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130535.c4AUsHsfoFMwQ2rzXlqz5LXVtmN3eaJT2F7V6SDuDEA@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/rocalution/default.nix    | 26 ++++++++++++++-----
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 64419a3ed83e..2dfee1a143c2 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -151,7 +151,7 @@ let
 
       rocwmma = self.callPackage ./rocwmma { };
 
-      #rocalution = self.callPackage ./rocalution { };
+      rocalution = self.callPackage ./rocalution { };
 
       rocmlir = self.rocmlir-rock;
       # 2026-10-20: no 10.0 update available
diff --git a/pkgs/development/rocm-modules/10/rocalution/default.nix b/pkgs/development/rocm-modules/10/rocalution/default.nix
index 8fd50e6fc589..beae8e2d3ec7 100644
--- a/pkgs/development/rocm-modules/10/rocalution/default.nix
+++ b/pkgs/development/rocm-modules/10/rocalution/default.nix
@@ -17,12 +17,15 @@
   buildTests ? false,
   buildBenchmarks ? false,
   buildSamples ? false,
-  gpuTargets ? clr.localGpuTargets or [ ], # gpuTargets = [ "gfx803" "gfx900:xnack-" "gfx906:xnack-" ... ]
+  # gpuTargets = [ "gfx803" "gfx900:xnack-" "gfx906:xnack-" ... ]
+  gpuTargets ? clr.localGpuTargets or [ ],
+  # for tests
+  rocalution,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "rocalution";
-  version = "7.2.4";
+  pname = "rocalution${clr.gpuArchSuffix}";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -39,10 +42,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rocALUTION";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-yPM26e8tGNpPScIriAPRb+6OZfdpX4PgE0E9bmc3FkU=";
+    repo = "rocm-libraries";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocalution"
+      "shared"
+    ];
+    hash = "sha256-fIntHp+NCC7v1tOnRq8W3tOSuSpdreC7CpUhkhui8xs=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocalution";
 
   nativeBuildInputs = [
     cmake
@@ -90,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall =
     lib.optionalString buildTests ''
       mkdir -p $test/bin
+      mv $out/bin/rocalution $test/bin
       mv $out/bin/rocalution-test $test/bin
     ''
     + lib.optionalString buildBenchmarks ''
@@ -111,6 +120,11 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.rocalutionTested = rocalution.override {
+    buildTests = true;
+    buildBenchmarks = true;
+    buildSamples = true;
+  };
 
   meta = {
     description = "Iterative sparse solvers for ROCm";
