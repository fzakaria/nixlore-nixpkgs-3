From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.qrcode: 8.2 -> 8.3.1
Date: Sat, 26 Dec 2026 15:27:43 +0000
Message-ID: <607676.patch.f82b02f2a42e@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676/commits/f82b02f2a42e065f3f6792e148e015b0d66ef7c9
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226152743.oqazrbPPTGPjfB0cRi45vtLEpbOi4F-MVTuzBRQCqOA@z>

Diff: https://github.com/lincolnloop/python-qrcode/compare/v8.2...v8.3.1

Changelog: https://github.com/lincolnloop/python-qrcode/blob/v8.3.1/CHANGES.rst

Add meta.sourceProvenance and update optional dependencies, clean up
unused package args while there. Also add `pythonImportsCheck`.
---
 .../python-modules/qrcode/default.nix          | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/qrcode/default.nix b/pkgs/development/python-modules/qrcode/default.nix
index d90e581c6568..4b25005e8f8c 100644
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
@@ -19,26 +17,19 @@
 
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
-    pil = [ pillow ];
-    png = [ pypng ];
-    all = [
-      pypng
-      pillow
-    ];
-  };
+  optional-dependencies.pil = [ pillow ];
 
   nativeCheckInputs = [
     mock
@@ -47,6 +38,8 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
+  pythonImportsCheck = [ "qrcode" ];
+
   meta = {
     description = "Python QR Code image generator";
     mainProgram = "qr";
@@ -54,5 +47,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/lincolnloop/python-qrcode/blob/v${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ attila ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
   };
 })
