From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] pypyPackages.numpy: Enable.
Date: Mon, 04 Feb 2019 09:38:33 +0000
Message-ID: <55182.patch.0c06548cc12f@nixpkgs.nixlore.dev>
In-Reply-To: <55182@nixpkgs.nixlore.dev>
References: <55182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55182/commits/0c06548cc12f42e54e83d7df954d820bd86693c8
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It Just Works now that everybody's versions have been bumped.
---
 pkgs/development/python-modules/numpy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 291a80a521b4..cb3054516082 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchPypi, python, buildPythonPackage, isPyPy, gfortran, pytest, blas, writeTextFile }:
+{ stdenv, lib, fetchPypi, python, buildPythonPackage, gfortran, pytest, blas, writeTextFile }:
 
 let
   blasImplementation = lib.nameFromURL blas.name "-";
@@ -24,7 +24,6 @@ in buildPythonPackage rec {
     sha256 = "31d3fe5b673e99d33d70cfee2ea8fe8dccd60f265c3ed990873a88647e3dd288";
   };
 
-  disabled = isPyPy;
   nativeBuildInputs = [ gfortran pytest ];
   buildInputs = [ blas ];
 
