From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.jsonpath-ng: 1.15.0 -> 1.18.0
Date: Thu, 31 Dec 2026 11:25:31 +0000
Message-ID: <609787.patch.b326ed470426@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/b326ed470426018108871011b21d898a9545d5b6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112531.faqcOw0Na1_MuVLeAB5SJJUrwJa78ffQb3hK3JiUTPs@z>

Diff: https://github.com/jsonpath-ng/jsonpath-ng/compare/v1.15.0...v1.18.0

Changelog: https://github.com/jsonpath-ng/jsonpath-ng/blob/v1.18.0/CHANGELOG.rst
---
 .../python-modules/jsonpath-ng/default.nix      | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpath-ng/default.nix b/pkgs/development/python-modules/jsonpath-ng/default.nix
index 1ead1b4840a4..6005b629711e 100644
--- a/pkgs/development/python-modules/jsonpath-ng/default.nix
+++ b/pkgs/development/python-modules/jsonpath-ng/default.nix
@@ -2,31 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   hypothesis,
-  ply,
+  pyfakefs,
   pytestCheckHook,
-  setuptools,
+  pyyaml,
 }:
 
 buildPythonPackage rec {
   pname = "jsonpath-ng";
-  version = "1.15.0";
+  version = "1.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jsonpath-ng";
     repo = "jsonpath-ng";
     tag = "v${version}";
-    hash = "sha256-VGAIsdPjmOOgRvXbABm6CF/7jQLX+foKCKjAhorNN04=";
+    hash = "sha256-Oufb+rNfDQSmVwQ5FjqFFVQEAyLrnM4Uw/dhQmPGd6w=";
   };
 
-  build-system = [ setuptools ];
-
-  dependencies = [ ply ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [
     hypothesis
+    pyfakefs
     pytestCheckHook
+    pyyaml
   ];
 
   disabledTestPaths = [
@@ -38,7 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "JSONPath implementation";
     homepage = "https://github.com/jsonpath-ng/jsonpath-ng";
-    changelog = "https://github.com/jsonpath-ng/jsonpath-ng/blob/v${version}/History.md";
+    changelog = "https://github.com/jsonpath-ng/jsonpath-ng/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "jsonpath_ng";
