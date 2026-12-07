From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/67] rocmPackages_10.hiprand: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:05 +0000
Message-ID: <598757.patch.6e551e13abba@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/6e551e13abba0dc0a87cce65f074fb07f3f3ddb9
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130505.OGgvNxuZzvrIfC1XTlRfQwol4lX_P5GQCNZA0sr3fMU@z>

---
 pkgs/development/rocm-modules/10/default.nix         |  2 +-
 pkgs/development/rocm-modules/10/hiprand/default.nix | 11 +++++++----
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 50772e18b3ff..2658e7a88160 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -116,7 +116,7 @@ let
 
       rocrand = self.callPackage ./rocrand { };
 
-      #hiprand = self.callPackage ./hiprand { };
+      hiprand = self.callPackage ./hiprand { };
 
       #rocfft = self.callPackage ./rocfft { };
 
diff --git a/pkgs/development/rocm-modules/10/hiprand/default.nix b/pkgs/development/rocm-modules/10/hiprand/default.nix
index 5e0fd0812ada..47ae5a2dfafa 100644
--- a/pkgs/development/rocm-modules/10/hiprand/default.nix
+++ b/pkgs/development/rocm-modules/10/hiprand/default.nix
@@ -10,11 +10,13 @@
   gtest,
   buildTests ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
+  # for test
+  hiprand
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "hiprand";
-  version = "7.2.4";
+  pname = "hiprand${clr.gpuArchSuffix}";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -26,12 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hiprand"
       "shared"
     ];
-    hash = "sha256-bjcwjN1dNukhoDAbiSpATlK6dtAwM8bOJTe3IjhdwwY=";
+    hash = "sha256-Cl2UP6n3Rd1gJmRbTvJjU+NjkF1dS3zzikoAIgmXw5U=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hiprand";
 
@@ -67,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.hiprandTested = hiprand.override{ buildTests = true; };
 
   meta = {
     description = "HIP wrapper for rocRAND and cuRAND";
