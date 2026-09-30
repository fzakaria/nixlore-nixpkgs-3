From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] python3Packages.python-slugify: 8.0.4 -> 9.1.3
Date: Wed, 30 Sep 2026 16:36:41 +0000
Message-ID: <568727.patch.83315cd3fbe3@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/83315cd3fbe34436b5b357e436741bc340e01776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163641.Cjahdp7JZnlYfbP2ma8hble5yBuBUzi3yVlD4poTLS0@z>

Diff: https://github.com/un33k/python-slugify/compare/v8.0.4...v9.1.3

Changelog: https://github.com/un33k/python-slugify/blob/v9.1.3/CHANGELOG.md
---
 .../python-modules/python-slugify/default.nix | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-slugify/default.nix b/pkgs/development/python-modules/python-slugify/default.nix
index ebc6ccf96c6b..17c1f6192e85 100644
--- a/pkgs/development/python-modules/python-slugify/default.nix
+++ b/pkgs/development/python-modules/python-slugify/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  anyascii,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
@@ -8,38 +9,37 @@
   unidecode,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-slugify";
-  version = "8.0.4";
+  version = "9.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "un33k";
     repo = "python-slugify";
-    tag = "v${version}";
-    hash = "sha256-zReUMIkItnDot3XyYCoPUNHrrAllbClWFYcxdTy3A30=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bCOsExVFv+R4T6HQcJK3biyIHOXf5Ax8ZA9jQfno8v4=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ text-unidecode ];
+  dependencies = [ text-unidecode ];
 
   optional-dependencies = {
+    anyascii = [ anyascii ];
     unidecode = [ unidecode ];
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  enabledTestPaths = [ "test.py" ];
-
   pythonImportsCheck = [ "slugify" ];
 
   meta = {
     description = "Python Slugify application that handles Unicode";
     mainProgram = "slugify";
     homepage = "https://github.com/un33k/python-slugify";
-    changelog = "https://github.com/un33k/python-slugify/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/un33k/python-slugify/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
