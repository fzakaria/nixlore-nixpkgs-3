From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/67] rocmPackages_10.rocm-smi: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:51 +0000
Message-ID: <598757.patch.83e441d3d08e@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/83e441d3d08e82ab96fa44454a249a30278ed1d0
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130451.RVrD_kqffdHqr7fXwabM_Hcg9mM7NafnufahrJYJKxs@z>

---
 pkgs/development/rocm-modules/10/default.nix          | 10 +++++-----
 pkgs/development/rocm-modules/10/rocm-smi/default.nix |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 598fa772c72e..21bbd9907f12 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -5,7 +5,7 @@
   newScope,
   #boost179,
   #opencv,
-  #python3Packages,
+  python3Packages,
   #openmpi,
   stdenv,
   pkgs,
@@ -17,7 +17,7 @@ let
     let
       inherit (self) llvm;
       origStdenv = stdenv;
-      #pyPackages = python3Packages;
+      pyPackages = python3Packages;
       #openmpi-orig = openmpi;
       rocmClangStdenv = llvm.rocmClangStdenv;
     in
@@ -61,9 +61,9 @@ let
       #    stdenv = origStdenv;
       #  };
 
-      #  rocm-smi = pyPackages.callPackage ./rocm-smi {
-      #    inherit (self) rocmUpdateScript;
-      #  };
+      rocm-smi = pyPackages.callPackage ./rocm-smi {
+        inherit (self) rocmUpdateScript;
+      };
 
       #  roctracer = self.callPackage ./roctracer { };
 
diff --git a/pkgs/development/rocm-modules/10/rocm-smi/default.nix b/pkgs/development/rocm-modules/10/rocm-smi/default.nix
index ad5309419916..c7923d655868 100644
--- a/pkgs/development/rocm-modules/10/rocm-smi/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-smi/default.nix
@@ -11,17 +11,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-smi";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocm-smi-lib"
       "shared"
     ];
-    hash = "sha256-Si8SbeVKUBtqk6h2QJ9ssQV68bLq6TvESrYXJuArHd8=";
+    hash = "sha256-pFVTw49W2P0dp5hcX2CTXOPFotNhX6o9jZ0XJpY9ZcM=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocm-smi-lib";
 
