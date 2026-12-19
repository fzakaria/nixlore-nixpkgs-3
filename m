From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/50] python3Packages.deebot-client: 18.7.0 -> 18.9.0
Date: Sat, 19 Dec 2026 22:23:53 +0000
Message-ID: <604828.patch.3d25523172df@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/3d25523172dfd484c72b9fe9c99d162e31c22f43
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222353.W7SjJrRIs-qP3IpYKCuOo0-tqM5Ig9MrFiw7EdpaDQ4@z>

Diff: https://github.com/DeebotUniverse/client.py/compare/18.7.0...18.9.0

Changelog: https://github.com/DeebotUniverse/client.py/releases/tag/18.9.0
---
 .../python-modules/deebot-client/default.nix  | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/deebot-client/default.nix b/pkgs/development/python-modules/deebot-client/default.nix
index 9d52dcfa548a..951b0ee0e3cd 100644
--- a/pkgs/development/python-modules/deebot-client/default.nix
+++ b/pkgs/development/python-modules/deebot-client/default.nix
@@ -8,7 +8,7 @@
   defusedxml,
   docker,
   fetchFromGitHub,
-  orjson,
+  meteorjson,
   pkg-config,
   pycountry,
   pyprojectVersionPatchHook,
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "deebot-client";
-  version = "18.7.0";
+  version = "18.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -34,14 +34,19 @@ buildPythonPackage (finalAttrs: {
     owner = "DeebotUniverse";
     repo = "client.py";
     tag = finalAttrs.version;
-    hash = "sha256-Eqq/4YruOxtgIeoHX0XedUCk1gf+KLN1uEhgAsGzSQk=";
+    hash = "sha256-Vf/R0gx0ez0XgdHuavndVkVejFu8CuvayElNua2tb3c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-zbwQgI+fXn2xVwbunt5cq5vykBgE0cUR/7tpBPyfJ/I=";
+    hash = "sha256-MpkVTkSsz7dCvkUaBLPEPOmJwhFhbj5e7+233DhkLzI=";
   };
 
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'rust-version = "1.100"' 'rust-version = "1.99"'
+  '';
+
   nativeBuildInputs = [
     pkg-config
     pyprojectVersionPatchHook
@@ -54,20 +59,16 @@ buildPythonPackage (finalAttrs: {
     xz
   ];
 
-  pythonRelaxDeps = [
-    "cryptography"
-  ];
-
   dependencies = [
     aiohttp
     aiomqtt
     cachetools
-    cryptography
     defusedxml
-    orjson
+    meteorjson
   ];
 
   nativeCheckInputs = [
+    cryptography
     docker
     pycountry
     pytest-asyncio
