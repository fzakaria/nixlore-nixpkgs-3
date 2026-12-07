From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/67] rocmPackages_10.hipcub: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:02 +0000
Message-ID: <598757.patch.c2f341a03c35@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/c2f341a03c359b26f8d5501709cc4692734be59c
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130502.mmmXG899KtVOTY_sch0LyXU2aHZ4wutvICq0X3tYKXM@z>

---
 pkgs/development/rocm-modules/10/default.nix        |  2 +-
 pkgs/development/rocm-modules/10/hipcub/default.nix | 12 ++++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 42bec5e97ce5..e4316fce3608 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -126,7 +126,7 @@ let
 
       #rocshmem = self.callPackage ./rocshmem { };
 
-      #hipcub = self.callPackage ./hipcub { };
+      hipcub = self.callPackage ./hipcub { };
 
       #hipsparse = self.callPackage ./hipsparse { };
 
diff --git a/pkgs/development/rocm-modules/10/hipcub/default.nix b/pkgs/development/rocm-modules/10/hipcub/default.nix
index a775d81509a1..205d0196a2f1 100644
--- a/pkgs/development/rocm-modules/10/hipcub/default.nix
+++ b/pkgs/development/rocm-modules/10/hipcub/default.nix
@@ -12,12 +12,14 @@
   buildTests ? false,
   buildBenchmarks ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
+  # for tests
+  hipcub
 }:
 
 # CUB can also be used as a backend instead of rocPRIM.
 stdenv.mkDerivation (finalAttrs: {
-  pname = "hipcub";
-  version = "7.2.4";
+  pname = "hipcub${clr.gpuArchSuffix}";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -32,12 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipcub"
       "shared"
     ];
-    hash = "sha256-geO6LS1osKAlmVRtiZ6keqFHsJccyB7pRZdWPEkue2M=";
+    hash = "sha256-d7rsd+kCaX4cxAQWuGHIx8Dxx+DFm4vLXFU3VZq6CxU=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipcub";
 
@@ -79,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString buildTests ''
       mkdir -p $test/bin
       mv $out/bin/test_* $test/bin
+      mv $out/bin/hipcub $test/bin
     ''
     + lib.optionalString buildBenchmarks ''
       mkdir -p $benchmark/bin
@@ -89,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.hipcubTested = hipcub.override{ buildTests = true; buildBenchmarks = true; };
 
   meta = {
     description = "Thin wrapper library on top of rocPRIM or CUB";
