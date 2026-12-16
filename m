From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/34] python3Packages.pipdeptree: unpin rustPackages_1_100
Date: Wed, 16 Dec 2026 19:03:19 +0000
Message-ID: <603347.patch.f18436883a98@nixpkgs.nixlore.dev>
In-Reply-To: <603347@nixpkgs.nixlore.dev>
References: <603347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603347/commits/f18436883a983d74517780ac45977128b7cca8c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pipdeptree/default.nix            | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
index 66da2a9e57ee..fdee89539ea7 100644
--- a/pkgs/development/python-modules/pipdeptree/default.nix
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -15,15 +15,13 @@
   pytest-mock,
   pytestCheckHook,
   python-sbom,
-  rustPackages_1_100,
+  rustc,
+  rustPlatform,
   scikit-build-core,
   setuptools-scm,
   versionCheckHook,
 }:
 
-let
-  rustPackages = rustPackages_1_100;
-in
 buildPythonPackage (finalAttrs: {
   pname = "pipdeptree";
   version = "4.2.20";
@@ -36,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-5mdOv+0Q7mWG2vEDRbvASEisFJludgtff9goUjOleS0=";
   };
 
-  cargoDeps = rustPackages.rustPlatform.fetchCargoVendor {
+  cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     hash = "sha256-IRVGJY61HXQDrnMOb9YBzUSnUuoBUyrWXScSAzpgKxk=";
   };
@@ -50,8 +48,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cargo
-    rustPackages.rustc
-    rustPackages.rustPlatform.cargoSetupHook
+    rustc
+    rustPlatform.cargoSetupHook
   ];
 
   build-system = [
