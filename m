From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] python3Packages.aiocomelit: 3.0.2 -> 3.0.3
Date: Sat, 19 Dec 2026 22:23:36 +0000
Message-ID: <604828.patch.12704b73d576@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/12704b73d57679e10d1a3764fb3926dc3f9c1550
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222336.FxTJ4HmPzK1FWHfz7L4uTSmLpiaOd0GEcorImKDK54g@z>

Diff: https://github.com/chemelli74/aiocomelit/compare/v3.0.2...v3.0.3

Changelog: https://github.com/chemelli74/aiocomelit/blob/v3.0.3/CHANGELOG.md
---
 pkgs/development/python-modules/aiocomelit/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiocomelit/default.nix b/pkgs/development/python-modules/aiocomelit/default.nix
index 8c6c5aafbd12..b6252215f424 100644
--- a/pkgs/development/python-modules/aiocomelit/default.nix
+++ b/pkgs/development/python-modules/aiocomelit/default.nix
@@ -5,7 +5,7 @@
   anyio,
   buildPythonPackage,
   fetchFromGitHub,
-  orjson,
+  meteorjson,
   pint,
   pytest-asyncio,
   pytest-cov-stub,
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiocomelit";
-  version = "3.0.2";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiocomelit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pjCjlgL/KqCDh/s2ALuf0xU90hsonae1j1E3KqGhnbM=";
+    hash = "sha256-6opsgbIBe7KbZ6GBXcpchYzpN4vwuaFPBraYMdnTHxU=";
   };
 
   postPatch = ''
@@ -31,13 +31,13 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "setuptools>=84.2.1" "setuptools"
   '';
 
-  pythonRelaxDeps = [ "orjson" ];
+  pythonRelaxDeps = [ "pint" ];
 
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
-    orjson
+    meteorjson
     pint
   ];
 
