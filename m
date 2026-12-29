From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiolyric: 2.2.1 -> 2.5.0
Date: Tue, 29 Dec 2026 22:08:02 +0000
Message-ID: <609164.patch.5b638ee1c072@nixpkgs.nixlore.dev>
In-Reply-To: <609164@nixpkgs.nixlore.dev>
References: <609164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609164/commits/5b638ee1c0727a2a4dd4a4448bb534b47f82b515
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/timmo001/aiolyric/releases/tag/2.5.0
---
 .../development/python-modules/aiolyric/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiolyric/default.nix b/pkgs/development/python-modules/aiolyric/default.nix
index c19896e19201..6faa45c05df3 100644
--- a/pkgs/development/python-modules/aiolyric/default.nix
+++ b/pkgs/development/python-modules/aiolyric/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   aiohttp,
-  aioresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
   packaging,
@@ -13,20 +13,17 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiolyric";
-  version = "2.2.1";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "timmo001";
     repo = "aiolyric";
     tag = finalAttrs.version;
-    hash = "sha256-F9mFpwvJrjKEtOIqd481feUVzZdHoC86PALc79FZMYg=";
+    hash = "sha256-DRo6B3N85LFMON/lsizNaFynfGc0IpMCp1KeaW1fvQ8=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==84.0.0" "setuptools"
-  '';
+  pythonRelaxBuildSystem = true;
 
   pythonRelaxDeps = [
     "aiohttp"
@@ -43,7 +40,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     pytest-asyncio
     pytestCheckHook
   ];
