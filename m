From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pycairo: fix build with Python 3.6
Date: Sat, 01 Apr 2017 02:56:16 +0000
Message-ID: <24522.patch.611eb4ae8eef@nixpkgs.nixlore.dev>
In-Reply-To: <24522@nixpkgs.nixlore.dev>
References: <24522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24522/commits/611eb4ae8eef994ef5f4d179dd8d04aa3a2f6a6e
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the same patch as for Python 3.5 so that this builds correctly.
Addresses #24501.
---
 pkgs/development/python-modules/pycairo/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index 5d002c096239..7f9c5bfd0b34 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, fetchpatch, python, buildPythonPackage, pkgconfig, cairo, xlibsWrapper, isPyPy, isPy35, isPy3k }:
+{ lib, fetchurl, fetchpatch, python, buildPythonPackage, pkgconfig, cairo, xlibsWrapper, isPyPy, isPy35, isPy36, isPy3k }:
 
 if (isPyPy) then throw "pycairo not supported for interpreter ${python.executable}" else buildPythonPackage rec {
   version = "1.10.0";
@@ -28,12 +28,14 @@ if (isPyPy) then throw "pycairo not supported for interpreter ${python.executabl
 
   buildInputs = [ python pkgconfig cairo xlibsWrapper ];
 
+  isPy35OrAbove = isPy35 || isPy36;
+
   configurePhase = ''
     (
       cd $(${python.executable} waf unpack)
       pwd
       patch -p1 < ${patch_waf}
-      ${lib.optionalString isPy35 "patch -p1 < ${patch_waf-py3_5}"}
+      ${lib.optionalString isPy35OrAbove "patch -p1 < ${patch_waf-py3_5}"}
     )
 
     ${python.executable} waf configure --prefix=$out
