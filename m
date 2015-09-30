From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jackmix: Build jackmix in two flavours
Date: Wed, 30 Sep 2015 12:10:41 +0000
Message-ID: <10152.patch.3bce303e05f3@nixpkgs.nixlore.dev>
In-Reply-To: <10152@nixpkgs.nixlore.dev>
References: <10152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10152/commits/3bce303e05f3310b19d9f47e9bb5c1ba484ee456
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flavours are:
- *jackmix* using jack2 (default)
- *jackmix_jack1* using jack1
---
 pkgs/applications/audio/jackmix/default.nix | 5 ++---
 pkgs/top-level/all-packages.nix             | 1 +
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/jackmix/default.nix b/pkgs/applications/audio/jackmix/default.nix
index 7d840198dc7c..8176a3404702 100644
--- a/pkgs/applications/audio/jackmix/default.nix
+++ b/pkgs/applications/audio/jackmix/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgs }:
+{ stdenv, fetchurl, pkgs, jack ? pkgs.libjack2 }:
 
 stdenv.mkDerivation rec {
   name = "jackmix-0.5.2";
@@ -11,9 +11,8 @@ stdenv.mkDerivation rec {
     pkgs.pkgconfig
     pkgs.scons
     pkgs.kde4.qt4
-    pkgs.jack1
     pkgs.lash
-    pkgs.libuuid # should be a propagatedBuildInput on jack1
+    jack
   ];
 
   buildPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0dcec4870b18..9d77849bbb77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11803,6 +11803,7 @@ let
   jackmeter = callPackage ../applications/audio/jackmeter { };
 
   jackmix = callPackage ../applications/audio/jackmix { };
+  jackmix_jack1 = jackmix.override { jack = jack1; };
 
   jalv = callPackage ../applications/audio/jalv { };
 
