From: "Daniel Wheeler" <daniel.wheeler2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.starlette: 0.13.0 -> 0.13.2
Date: Fri, 28 Feb 2020 16:47:35 +0000
Message-ID: <81304.patch.9a51c3e22f08@nixpkgs.nixlore.dev>
In-Reply-To: <81304@nixpkgs.nixlore.dev>
References: <81304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81304/commits/9a51c3e22f089204a4ee1b4e5550e559f7ced983
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition, use fetchurl instead of fetchPypi as this is now the
preferred method. This also makes the tests pass and, thus, the build,
which was failing.
---
 pkgs/development/python-modules/starlette/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index a2170db1bd48..bc483b8e1339 100644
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
+  version = "0.13.2";
   disabled = isPy27;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "6bd414152d40d000ccbf6aa40ed89718b40868366a0f69fb83034f416303acef";
+  src = fetchurl {
+    url = "https://github.com/encode/starlette/archive/${version}.tar.gz";
+    sha256 = "1snnmbyia7k18di6i3wij4vwmczcr6mj6x9fwrw7ndbil2r36g42";
   };
 
   propagatedBuildInputs = [
