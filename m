From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.brei: 0.2.4 -> 0.3.3
Date: Tue, 22 Dec 2026 00:07:50 +0000
Message-ID: <605776.patch.b9bbc0144d26@nixpkgs.nixlore.dev>
In-Reply-To: <605776@nixpkgs.nixlore.dev>
References: <605776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605776/commits/b9bbc0144d26737e91a64f038c7d75bba5c18c9c
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/entangled/brei/releases/tag/v0.3.3
Assisted-by: Antigravity (Gemini Neon)
---
 .../python-modules/brei/default.nix           | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/brei/default.nix b/pkgs/development/python-modules/brei/default.nix
index 733899f54d07..b6515a3bf3ae 100644
--- a/pkgs/development/python-modules/brei/default.nix
+++ b/pkgs/development/python-modules/brei/default.nix
@@ -2,10 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  argh,
+  hatchling,
+  click,
+  msgspec,
   rich,
-  rich-argparse,
+  rich-click,
   pytestCheckHook,
   hypothesis,
   pytest-asyncio,
@@ -14,22 +15,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "brei";
-  version = "0.2.4";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "entangled";
     repo = "brei";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6AwveNt+HUc/lRjKhdoxGLee8AqzIUePHfEK46nLuJY=";
+    hash = "sha256-VyIv0MP9RtikBDg50mZKcz7qfRotYIV9jsCV5WsQtrM=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
-    argh
+    click
+    msgspec
     rich
-    rich-argparse
+    rich-click
   ];
 
   nativeCheckInputs = [
@@ -39,11 +41,6 @@ buildPythonPackage (finalAttrs: {
     pytest-timeout
   ];
 
-  pythonRelaxDeps = [
-    "argh"
-    "rich"
-  ];
-
   pythonImportsCheck = [
     "brei"
   ];
@@ -51,7 +48,9 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Minimal build system";
     homepage = "https://github.com/entangled/brei";
+    changelog = "https://github.com/entangled/brei/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ mjm ];
+    mainProgram = "brei";
   };
 })
