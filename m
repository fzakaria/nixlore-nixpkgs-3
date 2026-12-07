From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/67] rocmPackages_10.hipblas-common: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:00 +0000
Message-ID: <598757.patch.beee7b3845f9@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/beee7b3845f96ed384e793253a617f0601c152fa
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130500.tnX-qURdggVBfW0vbjzeDu7VMYS0HNSc87_g2aImLtY@z>

---
 pkgs/development/rocm-modules/10/default.nix                | 2 +-
 pkgs/development/rocm-modules/10/hipblas-common/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index c1b8b72f997f..57e2c88d5cb2 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -158,7 +158,7 @@ let
 
       #hipsolver = self.callPackage ./hipsolver { };
 
-      #hipblas-common = self.callPackage ./hipblas-common { };
+      hipblas-common = self.callPackage ./hipblas-common { };
 
       #hipblas = self.callPackage ./hipblas { };
 
diff --git a/pkgs/development/rocm-modules/10/hipblas-common/default.nix b/pkgs/development/rocm-modules/10/hipblas-common/default.nix
index 6ddc7c8e258a..7544ba39f0ab 100644
--- a/pkgs/development/rocm-modules/10/hipblas-common/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblas-common/default.nix
@@ -8,17 +8,17 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas-common";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipblas-common"
       "shared"
     ];
-    hash = "sha256-83LgS4I1fMSaNtWdVFf1qhYRMT7a9jVzO3XpUzEipXg=";
+    hash = "sha256-XqTpDOCxCrxwUifreTSHDhVgne2CFahMi44VQMPNnjA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipblas-common";
 
