From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imgw-pib: 2.5.3 -> 3.0.0
Date: Fri, 18 Dec 2026 19:52:32 +0000
Message-ID: <604372.patch.59277baaffd8@nixpkgs.nixlore.dev>
In-Reply-To: <604372@nixpkgs.nixlore.dev>
References: <604372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604372/commits/59277baaffd81176a79056e5c52e03a530cf7062
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bieniu/imgw-pib/compare/2.5.3...3.0.0

Changelog: https://github.com/bieniu/imgw-pib/releases/tag/3.0.0
---
 .../development/python-modules/imgw-pib/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/imgw-pib/default.nix b/pkgs/development/python-modules/imgw-pib/default.nix
index d7992970f5f8..77b945962284 100644
--- a/pkgs/development/python-modules/imgw-pib/default.nix
+++ b/pkgs/development/python-modules/imgw-pib/default.nix
@@ -2,7 +2,6 @@
   aiofiles,
   aiohttp,
   aiointercept,
-  aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
@@ -11,20 +10,23 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
+  pythonOlder,
   setuptools,
   syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "imgw-pib";
-  version = "2.5.3";
+  version = "3.0.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.14";
+
   src = fetchFromGitHub {
     owner = "bieniu";
     repo = "imgw-pib";
     tag = finalAttrs.version;
-    hash = "sha256-gA3SGINITBcVf0oBOB90JXpeAGCs3FkH+56CCryO1NE=";
+    hash = "sha256-VNKiMFShmrYiSkGGX7pvJGlD6VYGX2J1o7j8MD1iQGg=";
   };
 
   build-system = [ setuptools ];
@@ -33,10 +35,6 @@ buildPythonPackage (finalAttrs: {
     pyprojectVersionPatchHook
   ];
 
-  pythonRelaxDeps = [
-    "aiohttp"
-  ];
-
   dependencies = [
     aiofiles
     aiohttp
@@ -47,7 +45,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     aiointercept
-    aioresponses
     freezegun
     pytest-asyncio
     pytestCheckHook
