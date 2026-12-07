From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/67] rocmPackages_10.tensile: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:11 +0000
Message-ID: <598757.patch.9a5daca4ad38@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/9a5daca4ad380d609dcdcb091f189e699929ee0b
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130511.3pQ0aZx7fmupYl7UG_Zwe2f-9YpYt0D_Xlzwv1ej8uI@z>

---
 pkgs/development/rocm-modules/10/default.nix         | 12 ++++++------
 pkgs/development/rocm-modules/10/tensile/default.nix |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 37232a275bd7..103f28ede75e 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -136,12 +136,12 @@ let
 
       #hiprt = self.callPackage ./hiprt { };
 
-      #tensile = pyPackages.callPackage ./tensile {
-      #  inherit (self)
-      #    rocmUpdateScript
-      #    clr
-      #    ;
-      #};
+      tensile = pyPackages.callPackage ./tensile {
+        inherit (self)
+          rocmUpdateScript
+          clr
+          ;
+      };
 
       #rocblas = self.callPackage ./rocblas { };
 
diff --git a/pkgs/development/rocm-modules/10/tensile/default.nix b/pkgs/development/rocm-modules/10/tensile/default.nix
index ee84ccc4eabe..99e8e2d33342 100644
--- a/pkgs/development/rocm-modules/10/tensile/default.nix
+++ b/pkgs/development/rocm-modules/10/tensile/default.nix
@@ -18,18 +18,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensile";
-  version = "7.2.4";
+  version = "10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "shared/tensile"
       "shared"
     ];
-    hash = "sha256-sYudPiEPGeZLmf6+3XfQDZqRXiKgRsGPucApzYwlGV8=";
+    hash = "sha256-NFeXnmCOpBlbWivmc1Q0/nU8VDqO1y82jMHYWBkKckc=";
   };
   sourceRoot = "${finalAttrs.src.name}/shared/tensile";
 
