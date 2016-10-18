From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] lhapdf,rivet: s/python/python2/
Date: Tue, 18 Oct 2016 22:58:39 +0000
Message-ID: <19666.patch.59a13d404f55@nixpkgs.nixlore.dev>
In-Reply-To: <19666@nixpkgs.nixlore.dev>
References: <19666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19666/commits/59a13d404f5557f451d9be30f242bd9bd62384ef
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/lhapdf/default.nix | 4 ++--
 pkgs/development/libraries/physics/rivet/default.nix  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/physics/lhapdf/default.nix b/pkgs/development/libraries/physics/lhapdf/default.nix
index ce58f46cbbcc..80f818459f53 100644
--- a/pkgs/development/libraries/physics/lhapdf/default.nix
+++ b/pkgs/development/libraries/physics/lhapdf/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, boost, python }:
+{ stdenv, fetchurl, boost, python2 }:
 
 stdenv.mkDerivation rec {
   name = "lhapdf-${version}";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "1sgbaxv8clcfy4d96fkwfyqcd4b29i0hwv32ry4vy69j5qiki0f2";
   };
 
-  buildInputs = [ boost python ];
+  buildInputs = [ boost python2 ];
 
   patches = [ ./distutils-c++.patch ];
 
diff --git a/pkgs/development/libraries/physics/rivet/default.nix b/pkgs/development/libraries/physics/rivet/default.nix
index bffc0a703bbf..7ea86732e897 100644
--- a/pkgs/development/libraries/physics/rivet/default.nix
+++ b/pkgs/development/libraries/physics/rivet/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fastjet, ghostscript, gsl, hepmc, imagemagick, less, python, texlive, yoda, which, makeWrapper }:
+{ stdenv, fetchurl, fastjet, ghostscript, gsl, hepmc, imagemagick, less, python2, texlive, yoda, which, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "rivet-${version}";
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     xcolor
     xkeyval
     ;};
-  buildInputs = [ ghostscript hepmc imagemagick python latex makeWrapper ];
+  buildInputs = [ ghostscript hepmc imagemagick python2 latex makeWrapper ];
   propagatedBuildInputs = [ fastjet gsl yoda ];
 
   preInstall = ''
