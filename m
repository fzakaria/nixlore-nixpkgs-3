From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reolink-aio: 0.23.3 -> 0.24.0
Date: Thu, 17 Dec 2026 07:36:58 +0000
Message-ID: <603552.patch.6c82cb4fe63f@nixpkgs.nixlore.dev>
In-Reply-To: <603552@nixpkgs.nixlore.dev>
References: <603552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603552/commits/6c82cb4fe63f89aedf534ca83c541e2a8c8ed86d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/starkillerOG/reolink_aio/releases/tag/0.24.0
---
 pkgs/development/python-modules/reolink-aio/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index 0f06246ae317..70035191cba0 100644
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
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = finalAttrs.version;
-    hash = "sha256-tZcGDApk4nHQZtJA0B+LcU4de9RW5+J9/mhbxYYawp8=";
+    hash = "sha256-QX6yx7F2xaZAlXEZB3TeriNXZGsDvpyVdRi+auauFDo=";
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
