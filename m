From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lrcalc: set format = "pyproject"
Date: Fri, 25 Dec 2026 20:12:48 +0000
Message-ID: <607362.patch.277fd41e85dc@nixpkgs.nixlore.dev>
In-Reply-To: <607362@nixpkgs.nixlore.dev>
References: <607362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607362/commits/277fd41e85dc627d1118a7e9d29b62e7a8091d23
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyproject.toml exists:
https://bitbucket.org/asbuch/lrcalc/src/48795f85b14e1948bcb2c0d88023263b5bcc81b9/python/pyproject.toml
---
 pkgs/development/python-modules/lrcalc/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lrcalc/default.nix b/pkgs/development/python-modules/lrcalc/default.nix
index 9c916f3994ad..51b8c88262c1 100644
--- a/pkgs/development/python-modules/lrcalc/default.nix
+++ b/pkgs/development/python-modules/lrcalc/default.nix
@@ -2,23 +2,25 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   cython,
   pkg-config,
   lrcalc,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "lrcalc";
   version = "2.1";
-  format = "setuptools";
+  format = "pyproject";
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "lrcalc";
     hash = "sha256-46BQmu2kh7QSs5GlLoF8o2tcBjqDBeCf1U1TJZ3Wqqk=";
   };
 
   nativeBuildInputs = [
+    setuptools
     cython
     pkg-config
   ];
@@ -33,4 +35,4 @@ buildPythonPackage rec {
     teams = [ lib.teams.sage ];
     license = lib.licenses.gpl3;
   };
-}
+})
