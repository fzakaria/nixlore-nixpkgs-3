From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-garmin: 0.1.55 -> 0.2.2
Date: Thu, 24 Dec 2026 19:40:05 +0000
Message-ID: <607006.patch.c06936f457cc@nixpkgs.nixlore.dev>
In-Reply-To: <607006@nixpkgs.nixlore.dev>
References: <607006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607006/commits/c06936f457cc8ae6454e72ae2c96b849d2bb2710
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-garmin/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ha-garmin/default.nix b/pkgs/development/python-modules/ha-garmin/default.nix
index 4fabbbec9cfa..8a043fa4f98a 100644
--- a/pkgs/development/python-modules/ha-garmin/default.nix
+++ b/pkgs/development/python-modules/ha-garmin/default.nix
@@ -3,31 +3,31 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  aiohttp,
   curl-cffi,
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
-  requests,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-garmin";
-  version = "0.1.55";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "ha-garmin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AnijX2HG29dG3duWMuhcvYCjQto+XfxAu9oF7X4hdR0=";
+    hash = "sha256-IDb7bmXcMzTDKFoGjt1eFTeOjHoIRmhNOa7tewhEZXo=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    aiohttp
     curl-cffi
     pydantic
-    requests
   ];
 
   nativeCheckInputs = [
