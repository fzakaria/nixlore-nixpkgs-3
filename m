From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rpds-py: 2026.9.1 -> 2026.12.2
Date: Thu, 31 Dec 2026 02:37:53 +0000
Message-ID: <609686.patch.39f82bb5358a@nixpkgs.nixlore.dev>
In-Reply-To: <609686@nixpkgs.nixlore.dev>
References: <609686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609686/commits/39f82bb5358a751ed6cd998b0b7e7cc1ce65abe2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/crate-py/rpds/compare/v2026.9.1...v2026.12.2

Changelog: https://github.com/crate-py/rpds/releases/tag/v2026.12.2
---
 .../python-modules/rpds-py/default.nix        | 23 +++++++------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
index 6b14c6ea1f1e..dc371f69ae60 100644
--- a/pkgs/development/python-modules/rpds-py/default.nix
+++ b/pkgs/development/python-modules/rpds-py/default.nix
@@ -1,40 +1,33 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
-  cargo,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
-  rustc,
   rustPlatform,
-  libiconv,
 }:
 
 buildPythonPackage rec {
   pname = "rpds-py";
-  version = "2026.9.1";
+  version = "2026.12.2";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "rpds_py";
-    inherit version;
-    hash = "sha256-R5Pvf3gmixJLc/qTNEDwHSWLuuAd6fpT6QgMmrBCWhI=";
+  src = fetchFromGitHub {
+    owner = "crate-py";
+    repo = "rpds";
+    tag = "v${version}";
+    hash = "sha256-YiBXvEEqIqctOCvXMRBlCy/BgqrXriA6H2D4WxmSLos=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-ffIVY9j7qLqvZ9V4xCQTtvjtlKUKegiyt8HbYorVE3s=";
+    hash = "sha256-RbbI1B+NIN6Uz6K74RVT8qZSgPLHMZlX8nA8aDUg8aI=";
   };
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
-    cargo
-    rustc
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "rpds" ];
