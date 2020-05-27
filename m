From: "Raimon Grau" <raimonster@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datasette: add setuptools to propagatedBuildInputs
Date: Wed, 27 May 2020 21:03:24 +0000
Message-ID: <89051.patch.a8a7cc476699@nixpkgs.nixlore.dev>
In-Reply-To: <89051@nixpkgs.nixlore.dev>
References: <89051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89051/commits/a8a7cc476699061c33359e440e550d09c6a7ea62
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasette/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/datasette/default.nix b/pkgs/development/python-modules/datasette/default.nix
index 06e611c8cbff..b5d9c3dfad6a 100644
--- a/pkgs/development/python-modules/datasette/default.nix
+++ b/pkgs/development/python-modules/datasette/default.nix
@@ -18,6 +18,7 @@
 , aiohttp
 , beautifulsoup4
 , asgiref
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -43,6 +44,7 @@ buildPythonPackage rec {
     pint
     pluggy
     uvicorn
+    setuptools
   ];
 
   checkInputs = [
