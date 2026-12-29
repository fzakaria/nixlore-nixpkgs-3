From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-xbox: 0.4.0 -> 0.4.1
Date: Tue, 29 Dec 2026 17:58:43 +0000
Message-ID: <609042.patch.9ed13c51a493@nixpkgs.nixlore.dev>
In-Reply-To: <609042@nixpkgs.nixlore.dev>
References: <609042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609042/commits/9ed13c51a493b8288429ff8efcde078f79c84060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/python-xbox/compare/v0.4.0...v0.4.1

Changelog: https://github.com/tr4nt0r/python-xbox/releases/tag/v0.4.1
---
 .../python-modules/python-xbox/default.nix       | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-xbox/default.nix b/pkgs/development/python-modules/python-xbox/default.nix
index 4ca4f165d425..2eb0f71bc52f 100644
--- a/pkgs/development/python-modules/python-xbox/default.nix
+++ b/pkgs/development/python-modules/python-xbox/default.nix
@@ -5,26 +5,26 @@
   freezegun,
   hatch-regex-commit,
   hatchling,
-  httpx,
+  httpx2,
   lib,
   ms-cv,
   platformdirs,
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
-  respx,
+  respx2,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-xbox";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "python-xbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y2dwurzhqHg6MewY65YwX7axc8tLrfkFLQGlAJFLUIo=";
+    hash = "sha256-WC0ESxdi5HiEhiCgU2m9fWcNIVewBw7cZ/lJkAKdk4E=";
   };
 
   build-system = [
@@ -32,13 +32,9 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
-  pythonRelaxDeps = [
-    "pydantic"
-  ];
-
   dependencies = [
     cryptography
-    httpx
+    httpx2
     ms-cv
     pydantic
   ];
@@ -55,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     freezegun
     pytest-asyncio
     pytestCheckHook
-    respx
+    respx2
   ];
 
   meta = {
