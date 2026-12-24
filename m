From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.openccu-data: 2026.9.1 -> 2026.12.8
Date: Thu, 24 Dec 2026 23:04:07 +0000
Message-ID: <607080.patch.7a5eb5324128@nixpkgs.nixlore.dev>
In-Reply-To: <607080@nixpkgs.nixlore.dev>
References: <607080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607080/commits/7a5eb5324128550098cc68996930916a053a0d62
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-data/compare/2026.9.1...2026.12.8

Changelog: https://github.com/SukramJ/openccu-data/blob/2026.12.8/changelog.md
---
 pkgs/development/python-modules/openccu-data/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-data/default.nix b/pkgs/development/python-modules/openccu-data/default.nix
index d404de57f5c4..6aac89a97e94 100644
--- a/pkgs/development/python-modules/openccu-data/default.nix
+++ b/pkgs/development/python-modules/openccu-data/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  jsonschema,
   lib,
   pytestCheckHook,
   setuptools,
@@ -8,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-data";
-  version = "2026.9.1";
+  version = "2026.12.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-data";
     tag = finalAttrs.version;
-    hash = "sha256-GfGsPib4uPS3i5sZXikFxSQ2BnBQsQwYCfy2PgIIQ1s=";
+    hash = "sha256-LtPHc0vjP+abGw/1MUSb+uDkVEb07RZfymJifQ7J65s=";
   };
 
   build-system = [ setuptools ];
@@ -23,6 +24,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "openccu_data" ];
 
   nativeCheckInputs = [
+    jsonschema
     pytestCheckHook
   ];
 
