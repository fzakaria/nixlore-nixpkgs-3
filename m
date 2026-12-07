From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/67] rocmPackages_10.rocmlir: enable for 10.0
Date: Mon, 07 Dec 2026 13:05:30 +0000
Message-ID: <598757.patch.f6c6409f8582@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/f6c6409f8582bf67517c7f2865f915b12bf3cbfe
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130530.P4FsnuToy4qgQe4P3p0uWt4XPqR2wCubCUgdtBjQQ0E@z>

---
 pkgs/development/rocm-modules/10/default.nix         | 9 +++++----
 pkgs/development/rocm-modules/10/rocmlir/default.nix | 6 ++++++
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 27c107909372..a2f26b1bd4b8 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -153,10 +153,11 @@ let
 
       #rocalution = self.callPackage ./rocalution { };
 
-      #rocmlir-rock = self.callPackage ./rocmlir {
-      #  buildRockCompiler = true;
-      #};
-      #rocmlir = self.rocmlir-rock;
+      rocmlir = self.rocmlir-rock;
+      # 2026-10-20: no 10.0 update available
+      rocmlir-rock = self.callPackage ./rocmlir {
+        buildRockCompiler = true;
+      };
 
       #hipsolver = self.callPackage ./hipsolver { };
 
diff --git a/pkgs/development/rocm-modules/10/rocmlir/default.nix b/pkgs/development/rocm-modules/10/rocmlir/default.nix
index 5881ec120eaf..cc3218a79848 100644
--- a/pkgs/development/rocm-modules/10/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/10/rocmlir/default.nix
@@ -17,6 +17,8 @@
   python3Packages,
   buildRockCompiler ? false,
   buildTests ? false, # `argument of type 'NoneType' is not iterable`
+  # for tests
+  rocmlir,
 }:
 
 # FIXME: rocmlir has an entire separate LLVM build in a subdirectory this is silly
@@ -150,6 +152,10 @@ stdenv.mkDerivation (finalAttrs: {
     inherit finalAttrs;
     page = "tags";
   };
+  passthru.tests.rocmlirTested = rocmlir.override {
+    buildRockCompiler = false;
+    buildTests = true;
+  };
 
   meta = {
     description = "MLIR-based convolution and GEMM kernel generator";
