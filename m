From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] python3Packages.reolink-aio: 0.23.3 -> 0.23.4
Date: Sat, 19 Dec 2026 22:23:48 +0000
Message-ID: <604828.patch.8085d51eb7dd@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/8085d51eb7dd265738d40cfd70813f00ca97179f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222348.eTCy90PyscFhoUKrPmUzwnX91sMqLZcyYjut8oVuWfE@z>

Diff: https://github.com/starkillerOG/reolink_aio/compare/0.23.3...0.23.4

Changelog: https://github.com/starkillerOG/reolink_aio/releases/tag/0.23.4
---
 pkgs/development/python-modules/reolink-aio/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index 0f06246ae317..c268114845cb 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -4,7 +4,7 @@
   aiortsp,
   buildPythonPackage,
   fetchFromGitHub,
-  orjson,
+  meteorjson,
   pycryptodomex,
   setuptools,
   typing-extensions,
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reolink-aio";
-  version = "0.23.3";
+  version = "0.23.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = finalAttrs.version;
-    hash = "sha256-tZcGDApk4nHQZtJA0B+LcU4de9RW5+J9/mhbxYYawp8=";
+    hash = "sha256-+iOULAtsXCZ8/mOp5jExOLzejS+U0tEjjDRDeKiNjDU=";
   };
 
   build-system = [ setuptools ];
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     aiortsp
-    orjson
+    meteorjson
     pycryptodomex
     typing-extensions
   ];
