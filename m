From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.cle: 10.0.8 -> 10.0.10
Date: Mon, 28 Dec 2026 11:41:45 +0000
Message-ID: <608430.patch.8637e976d91b@nixpkgs.nixlore.dev>
In-Reply-To: <608430@nixpkgs.nixlore.dev>
References: <608430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608430/commits/8637e976d91be92407e28d28f3ee6a7de95bfbf0
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/cle/compare/v10.0.8...v10.0.10
---
 pkgs/development/python-modules/cle/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index 3225292d41d2..6fd043889902 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -4,6 +4,7 @@
   arpy,
   buildPythonPackage,
   cart,
+  cffi,
   fetchFromGitHub,
   minidump,
   pefile,
@@ -22,14 +23,14 @@ buildPythonPackage (finalAttrs: {
   pname = "cle";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.8";
+  version = "10.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "cle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hVBaTS2IeHJRv8f14i2jWCFCG+7x218gbOXiZZ4aQdA=";
+    hash = "sha256-lS/evB2tjMnPFKS4dNVkKT5yjZ2aU3iGcrIQDtPg0hM=";
   };
 
   pythonRelaxDeps = [ "arpy" ];
@@ -55,6 +56,7 @@ buildPythonPackage (finalAttrs: {
   optional-dependencies.pdb = [ pyxdia ];
 
   nativeCheckInputs = [
+    cffi
     pytestCheckHook
     writableTmpDirAsHomeHook
   ];
@@ -67,7 +69,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "binaries";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yB9R2MvnUCgLY61ejvf+qRj65YDDkVSifxvtqRJbYOk=";
+    hash = "sha256-dzj0OFmZNvLaHM8wG7K2l/hE/syNIKppgnhZq0gp0zk=";
   };
 
   disabledTests = [
@@ -92,6 +94,7 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       connornelson
       fab
+      MishowHD
     ];
   };
 })
