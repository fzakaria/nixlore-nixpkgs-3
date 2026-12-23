From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cramjam: 2.15.0 -> 2.15.1
Date: Wed, 23 Dec 2026 22:31:33 +0000
Message-ID: <606675.patch.dbdf80115d77@nixpkgs.nixlore.dev>
In-Reply-To: <606675@nixpkgs.nixlore.dev>
References: <606675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606675/commits/dbdf80115d77aaeb0e1613461126313424554457
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/milesgranger/cramjam/compare/v2.15.0...v2.15.1

Changelog: https://github.com/milesgranger/cramjam/releases/tag/v2.15.1
---
 pkgs/development/python-modules/cramjam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index 6e082a243e8f..c6e68f951ca8 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -16,19 +16,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cramjam";
-  version = "2.15.0";
+  version = "2.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "milesgranger";
     repo = "cramjam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cs0Wueped/LQpg38uW+ixCnWUzNuEg93gvSORdo0z3E=";
+    hash = "sha256-19oshZdq5xT5IxCOQy62AlBk82C8XNaIq9UB3aDhCw4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname src version;
-    hash = "sha256-g3wSkyfFt6reKshPjJDELTVshPqLI64t1TMP92vXd3E=";
+    hash = "sha256-4KfwV/AbEdZ7p/dPLY0UYBXvJrhXb/4dSUcGrV5t1ew=";
   };
 
   nativeBuildInputs = [
