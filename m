From: "Daniel Wheeler" <daniel.wheeler2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.starlette: 0.13 -> 0.12.9
Date: Tue, 25 Feb 2020 20:59:20 +0000
Message-ID: <81055.patch.1ab46072f6de@nixpkgs.nixlore.dev>
In-Reply-To: <81055@nixpkgs.nixlore.dev>
References: <81055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81055/commits/1ab46072f6decad992bdf52845d43bde84cac239
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Revert Starlette to 0.12.9 as Fastapi requires that specific
   version 16of Starlette. Fastapi is Starlette's only dependent.

 - Use fetchurl in place of fetchPypi as fetchurl gets all the
   Starlette test suite.
---
 pkgs/development/python-modules/starlette/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index a2170db1bd48..aec61895d939 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , buildPythonPackage
-, fetchPypi
+, fetchurl
 , aiofiles
 , graphene
 , itsdangerous
@@ -20,12 +20,12 @@
 
 buildPythonPackage rec {
   pname = "starlette";
-  version = "0.13.0";
+  version = "0.12.9";
   disabled = isPy27;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "6bd414152d40d000ccbf6aa40ed89718b40868366a0f69fb83034f416303acef";
+  src = fetchurl {
+    url = "https://github.com/encode/starlette/archive/${version}.tar.gz";
+    sha256 = "0d3g44hajqmjlr46mf527algqf6a5zh7k7dssl6hwzqm71qr09jp";
   };
 
   propagatedBuildInputs = [
@@ -44,6 +44,7 @@ buildPythonPackage rec {
   checkInputs = [
     pytest
     aiosqlite
+    graphene
   ];
 
   checkPhase = ''
