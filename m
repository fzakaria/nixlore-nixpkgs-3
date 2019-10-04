From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Improve pythonSupport handling
Date: Fri, 04 Oct 2019 08:27:17 +0000
Message-ID: <70372.patch.a246b74f2176@nixpkgs.nixlore.dev>
In-Reply-To: <70372@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372/commits/a246b74f21765bf08b57c6e1ca2d5bef6226ca1c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use pythonPackages instead of just python and add an attribute to
python-packages.nix.
---
 pkgs/development/libraries/gaia/default.nix | 14 +++++++-------
 pkgs/top-level/python-packages.nix          |  5 +++++
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
index 0809f4d62a1f..9195317b7b4e 100644
--- a/pkgs/development/libraries/gaia/default.nix
+++ b/pkgs/development/libraries/gaia/default.nix
@@ -7,15 +7,15 @@
 , wafHook
 , makeWrapper
 , qt4
-, python
-, pythonSupport ? true
+, pythonPackages
+, pythonSupport ? false
 # Default to false since it breaks the build, see https://github.com/MTG/gaia/issues/11
 , stlfacadeSupport ? false
 , assertsSupport ? true
 , cyclopsSupport ? true
 }:
 
-assert pythonSupport -> python != null;
+assert pythonSupport -> pythonPackages != null;
 
 stdenv.mkDerivation rec {
   pname = "gaia";
@@ -37,9 +37,9 @@ stdenv.mkDerivation rec {
   '';
 
   # This is not exactly specified in upstream's README but it's needed by the
-  # resultings $out/bin/gaiafusion script
+  # resulting $out/bin/gaiafusion script
   pythonEnv = (if pythonSupport then
-    python.withPackages(ps: with ps; [
+    pythonPackages.python.withPackages(ps: with ps; [
       pyyaml
     ])
   else null);
@@ -66,10 +66,10 @@ stdenv.mkDerivation rec {
     ++ lib.optionals (cyclopsSupport) [ "--with-cyclops" ]
   ;
   # only gaiafusion is a python executable that needs patchShebangs
-  postInstall = lib.optionalString ''
+  postInstall = lib.optionalString (pythonSupport) ''
     # We can't use patchShebangs because it will use bare bones $python/bin/python
     # and we need a python environment with pyyaml
-    wrapProgram $out/bin/gaiafusion --prefix PYTHONPATH : $out/${python.sitePackages}:${pythonEnv}/${python.sitePackages}
+    wrapProgram $out/bin/gaiafusion --prefix PYTHONPATH : $out/${pythonPackages.python.sitePackages}:${pythonEnv}/${pythonPackages.python.sitePackages}
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c269c830fdfb..3c9786fa45ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2372,6 +2372,11 @@ in {
 
   fx2 = callPackage ../development/python-modules/fx2 { };
 
+  gaia = (toPythonModule (pkgs.gaia.override {
+    pythonPackages = self;
+    pythonSupport = true;
+  }));
+
   gateone = callPackage ../development/python-modules/gateone { };
 
   GeoIP = callPackage ../development/python-modules/GeoIP { };
