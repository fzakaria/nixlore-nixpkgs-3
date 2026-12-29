From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioopenexchangerates: 0.7.0 -> 0.9.0
Date: Tue, 29 Dec 2026 22:07:52 +0000
Message-ID: <609163.patch.4ef128ee57ec@nixpkgs.nixlore.dev>
In-Reply-To: <609163@nixpkgs.nixlore.dev>
References: <609163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609163/commits/4ef128ee57ecf66a611d666c0759e9181e612c30
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MartinHjelmare/aioopenexchangerates/blob/v0.9.0/CHANGELOG.md
---
 .../python-modules/aioopenexchangerates/default.nix    | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioopenexchangerates/default.nix b/pkgs/development/python-modules/aioopenexchangerates/default.nix
index e19043d9043e..e83d0778e175 100644
--- a/pkgs/development/python-modules/aioopenexchangerates/default.nix
+++ b/pkgs/development/python-modules/aioopenexchangerates/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   aiohttp,
-  aioresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
   mashumaro,
@@ -9,18 +9,19 @@
   pytest-cov-stub,
   pytestCheckHook,
   setuptools,
+  sybil,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aioopenexchangerates";
-  version = "0.7.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MartinHjelmare";
     repo = "aioopenexchangerates";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pNjpeoXBlz2bdUeEsOlW7RJmbKTZGuBVTLHymGHwAiY=";
+    hash = "sha256-NgcKWe3l3+JAZNrgydlb/669A9IrkbyIUu6cHk3zPuY=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
@@ -33,10 +34,11 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     pytest-aiohttp
     pytest-cov-stub
     pytestCheckHook
+    sybil
   ];
 
   pythonImportsCheck = [ "aioopenexchangerates" ];
