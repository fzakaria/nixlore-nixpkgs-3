From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] Remove clanlib
Date: Fri, 04 Nov 2016 02:11:35 +0000
Message-ID: <20142.patch.2a22c80000ab@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/2a22c80000ab5d1474291489f5592ca1dcc4a924
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build, website no longer exists
---
 .../development/libraries/clanlib/default.nix | 19 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 21 deletions(-)
 delete mode 100644 pkgs/development/libraries/clanlib/default.nix

diff --git a/pkgs/development/libraries/clanlib/default.nix b/pkgs/development/libraries/clanlib/default.nix
deleted file mode 100644
index d4d46dd696c1..000000000000
--- a/pkgs/development/libraries/clanlib/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-stdenv, fetchurl, zlib,
-libpng, libjpeg, libvorbis, libogg,
-libX11, xf86vidmodeproto, libXxf86vm, libXmu, mesa
-}:
-
-stdenv.mkDerivation {
-  name = "clanlib-0.8.0";
-  src = fetchurl {
-    url = http://www.clanlib.org/download/releases-0.8/ClanLib-0.8.0.tgz;
-    sha256 = "1rjr601h3hisrhvpkrj00wirx5hyfbppv9rla400wx7a42xvvyfy";
-  };
-
-  buildInputs = [zlib libpng libjpeg
-                 libvorbis libogg libX11
-                 xf86vidmodeproto libXmu
-                 mesa libXxf86vm
-                ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1c2ab9cc5e0..13a794628fa1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6655,8 +6655,6 @@ in
 
   cl = callPackage ../development/libraries/cl { };
 
-  clanlib = callPackage ../development/libraries/clanlib { };
-
   classads = callPackage ../development/libraries/classads { };
 
   classpath = callPackage ../development/libraries/java/classpath {
