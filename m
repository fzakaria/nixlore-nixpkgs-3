From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qrcode: 8.2 -> 8.3.1
Date: Sat, 26 Dec 2026 15:27:43 +0000
Message-ID: <607676.patch.066d325cb430@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676/commits/066d325cb4304a016419050e097f245c140eec20
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lincolnloop/python-qrcode/compare/v8.2...v8.3.1

Changelog: https://github.com/lincolnloop/python-qrcode/blob/v8.3.1/CHANGES.rst

Add meta.sourceProvenance and update optional dependencies, clean up
unused package args while there.
---
 .../python-modules/qrcode/default.nix           | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/qrcode/default.nix b/pkgs/development/python-modules/qrcode/default.nix
index d90e581c6568..d806cb56ce28 100644
--- a/pkgs/development/python-modules/qrcode/default.nix
+++ b/pkgs/development/python-modules/qrcode/default.nix
@@ -2,14 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
 
   # build-system
   poetry-core,
 
   # dependencies
   pillow,
-  pypng,
 
   # tests
   mock,
@@ -19,25 +17,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qrcode";
-  version = "8.2";
+  version = "8.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lincolnloop";
     repo = "python-qrcode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qLIYUFnBJQGidnfC0bQAkO/aUmT94uXFMeMhnUgUnfQ=";
+    hash = "sha256-dOudAY0Pe1QweSansQgRAUEcTDXAg32NPW0q+MVWQiI=";
   };
 
   build-system = [ poetry-core ];
 
-  optional-dependencies = {
+  optional-dependencies = let
     pil = [ pillow ];
-    png = [ pypng ];
-    all = [
-      pypng
-      pillow
-    ];
+  in {
+    inherit pil;
+    all = pil;
   };
 
   nativeCheckInputs = [
@@ -54,5 +50,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/lincolnloop/python-qrcode/blob/v${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ attila ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
   };
 })
