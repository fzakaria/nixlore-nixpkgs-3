From: "Moritz Maxeiner" <moritz@ucworks.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Dashify seafileShared and seafileClient
Date: Wed, 05 Feb 2014 08:54:34 +0000
Message-ID: <1680.patch.3d7010b5b70c@nixpkgs.nixlore.dev>
In-Reply-To: <1680@nixpkgs.nixlore.dev>
References: <1680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1680/commits/3d7010b5b70cf9008da986874a76231a37708ffb
X-GitHub-Login: MoritzMaxeiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seafile-client/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix                         | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
index 8640389f9d3b..82e5d08da413 100644
--- a/pkgs/applications/networking/seafile-client/default.nix
+++ b/pkgs/applications/networking/seafile-client/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, writeScript, pkgconfig, cmake, qt4, seafileShared, ccnet, makeWrapper}:
+{stdenv, fetchurl, writeScript, pkgconfig, cmake, qt4, seafile-shared, ccnet, makeWrapper}:
 
 stdenv.mkDerivation rec
 {
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec
     sha256 = "d98515ea229df702cbe973d85ec0bd5cf3f5282ef1022ba0157d5301b521c8e0";
   };
 
-  buildInputs = [ pkgconfig cmake qt4 seafileShared makeWrapper ];
+  buildInputs = [ pkgconfig cmake qt4 seafile-shared makeWrapper ];
 
   builder = writeScript "${name}-builder.sh" ''
   source $stdenv/setup
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec
   make install
 
   wrapProgram $out/bin/seafile-applet \
-    --suffix PATH : ${ccnet}/bin:${seafileShared}/bin
+    --suffix PATH : ${ccnet}/bin:${seafile-shared}/bin
   '';
 
   meta =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19261ef2fe18..7425338225f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8712,7 +8712,7 @@ let
     inherit (gnome) libart_lgpl;
   };
 
-  seafileClient = callPackage ../applications/networking/seafile-client { };
+  seafile-client = callPackage ../applications/networking/seafile-client { };
 
   seeks = callPackage ../tools/networking/p2p/seeks {
     opencv = opencv_2_1;
@@ -10235,7 +10235,7 @@ let
 
   saneFrontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
-  seafileShared = callPackage ../misc/seafile-shared { };
+  seafile-shared = callPackage ../misc/seafile-shared { };
 
   slock = callPackage ../misc/screensavers/slock { };
 
