From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] python3Packages.aiohpprinter: 3.9.0 -> 3.9.1
Date: Sat, 19 Dec 2026 22:23:37 +0000
Message-ID: <604828.patch.00f04519bd2b@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/00f04519bd2ba8e9d4f5fa3be67f25183b7b4edf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222337.XvfYeSC4xSuIdgZu58IF2fSwuQwEO5-_YXxCaDX7JBw@z>

Diff: https://github.com/chemelli74/aiohpprinter/compare/v3.9.0...v3.9.1

Changelog: https://github.com/chemelli74/aiohpprinter/releases/tag/v3.9.1
---
 pkgs/development/python-modules/aiohpprinter/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiohpprinter/default.nix b/pkgs/development/python-modules/aiohpprinter/default.nix
index 69e098702d3d..e6a33e61c227 100644
--- a/pkgs/development/python-modules/aiohpprinter/default.nix
+++ b/pkgs/development/python-modules/aiohpprinter/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
   defusedxml,
   fetchFromGitHub,
-  orjson,
+  meteorjson,
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohpprinter";
-  version = "3.9.0";
+  version = "3.9.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "chemelli74";
     repo = "aiohpprinter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gyp52L7R04Av9qLmqC8w6gaT8SiVOhpk7bn59NCcNkg=";
+    hash = "sha256-T3zUf23BdfBfE4MnA/u+lX/Q3kLxdUHrKaoGcV5KJCY=";
   };
 
   postPatch = ''
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     defusedxml
-    orjson
+    meteorjson
     yarl
   ];
 
