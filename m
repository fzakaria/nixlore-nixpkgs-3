From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] python3Packages.aiovitesy: 1.4.9 -> 1.4.10
Date: Sat, 19 Dec 2026 22:23:39 +0000
Message-ID: <604828.patch.0fbda58c2867@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/0fbda58c2867a84e1cd920a52825c70fea3c65cb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222339.STFDuSZVvhtFEaAiRh_kho70kUsaFyvfOu9RrCzpfUk@z>

Diff: https://github.com/chemelli74/aiovitesy/compare/v1.4.9...v1.4.10

Changelog: https://github.com/chemelli74/aiovitesy/blob/v1.4.10/CHANGELOG.md
---
 pkgs/development/python-modules/aiovitesy/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiovitesy/default.nix b/pkgs/development/python-modules/aiovitesy/default.nix
index 4ecdb4e58a85..a954a7c74618 100644
--- a/pkgs/development/python-modules/aiovitesy/default.nix
+++ b/pkgs/development/python-modules/aiovitesy/default.nix
@@ -5,8 +5,8 @@
   buildPythonPackage,
   certifi,
   fetchFromGitHub,
+  meteorjson,
   openssl,
-  orjson,
   pytest-cov-stub,
   pytestCheckHook,
   setuptools,
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovitesy";
-  version = "1.4.9";
+  version = "1.4.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiovitesy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1okeOjjC2zC9AkUt4A6Stke2smqDNaPVNX241+ubBF0=";
+    hash = "sha256-hL7RqXHfhskh8z4gRJSi8tn/9axhDqiDT5oOYs0x4KM=";
   };
 
   postPatch = ''
@@ -31,9 +31,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
-    "aiohttp"
     "certifi"
-    "orjson"
   ];
 
   build-system = [ setuptools ];
@@ -42,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     aiohttp
     aiomqtt
     certifi
-    orjson
+    meteorjson
     yarl
   ];
 
