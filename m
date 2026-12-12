From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.opentype-sanitizer: 9.1.0 -> 9.2.0
Date: Sat, 12 Dec 2026 15:20:25 +0000
Message-ID: <601400.patch.a7f247f0be8b@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/a7f247f0be8b442d9777df36203c6a7a1cdd6217
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152025.ctURKRccmUP8b2niOtNd5ZfWhlFgocV1CQHn9c9iUeA@z>

Diff: https://github.com/googlefonts/ots-python/compare/v9.1.0...v9.2.0

Changelog: https://github.com/googlefonts/ots-python/releases/tag/v9.2.0
---
 .../opentype-sanitizer/default.nix            | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/opentype-sanitizer/default.nix b/pkgs/development/python-modules/opentype-sanitizer/default.nix
index da37b457f48e..bae5893b56b0 100644
--- a/pkgs/development/python-modules/opentype-sanitizer/default.nix
+++ b/pkgs/development/python-modules/opentype-sanitizer/default.nix
@@ -4,19 +4,22 @@
   fetchPypi,
   replaceVars,
   opentype-sanitizer,
+  meson,
+  ninja,
+  setuptools,
   setuptools-scm,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "opentype-sanitizer";
-  version = "9.1.0";
-  format = "setuptools";
+  version = "9.2.0";
+  pyproject = true;
 
   src = fetchPypi {
-    pname = "opentype-sanitizer";
-    inherit version;
-    hash = "sha256-1Zdd+eRECimZl8L8CCkm7pCjN0TafSsc5i2Y6/oH88I=";
+    pname = "opentype_sanitizer";
+    inherit (finalAttrs) version;
+    hash = "sha256-k7UdARGKA39dQpocNm0F2rrYTCDbFwuiuzNzYcAvZbQ=";
   };
 
   patches = [
@@ -28,15 +31,22 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ opentype-sanitizer ];
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    meson
+    ninja
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [ "ots" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
+    changelog = "https://github.com/googlefonts/ots-python/releases/tag/v${finalAttrs.version}";
     description = "Python wrapper for ots (OpenType Sanitizer)";
     homepage = "https://github.com/googlefonts/ots-python";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ danc86 ];
   };
-}
+})
