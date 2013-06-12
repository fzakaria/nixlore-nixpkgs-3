From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Move all slic3r data to $out/share/slic3r to prevent cluttering.
Date: Wed, 12 Jun 2013 20:09:34 +0000
Message-ID: <614.patch.6ae8d407316b@nixpkgs.nixlore.dev>
In-Reply-To: <614@nixpkgs.nixlore.dev>
References: <614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/614/commits/6ae8d407316b9bd2761ca26daf832a8ede9610e7
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/misc/slic3r/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
index 5ca13dddf966..0a74946ab57b 100644
--- a/pkgs/applications/misc/slic3r/default.nix
+++ b/pkgs/applications/misc/slic3r/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPerlPackage, fetchgit, perl, perlPackages, makeWrapper }:
+{ stdenv, fetchgit, perl, perlPackages, makeWrapper }:
 
 let
   perlInputs = with perlPackages; [
@@ -9,7 +9,6 @@ let
     MathClipper
     MathConvexHullMonotoneChain
     MathGeometryVoronoi
-    MathGeometryVoronoi
     MathPlanePath
     Moo
     Wx
@@ -35,10 +34,11 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
+    mkdir -vp $out/share/slic3r/
+    cp -r * $out/share/slic3r/
+    wrapProgram $out/share/slic3r/slic3r.pl --prefix PERL5LIB : $PERL5LIB
     mkdir -vp $out/bin
-    cp -r * $out/
-    wrapProgram $out/slic3r.pl --prefix PERL5LIB : $PERL5LIB
-    ln -s $out/slic3r.pl $out/bin/slic3r.pl
+    ln -s $out/share/slic3r/slic3r.pl $out/bin/slic3r.pl
   '';
 
   meta = {
