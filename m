From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] allegro: fixing darwin
Date: Mon, 07 Mar 2016 03:00:32 +0000
Message-ID: <13727.patch.76748c3aa6d9@nixpkgs.nixlore.dev>
In-Reply-To: <13727@nixpkgs.nixlore.dev>
References: <13727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13727/commits/76748c3aa6d9cf4c4911186e647505f50746f840
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/allegro/default.nix | 12 +++++++++---
 pkgs/top-level/all-packages.nix                |  4 +++-
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
index deb3a6877e89..94ddb2219325 100644
--- a/pkgs/development/libraries/allegro/default.nix
+++ b/pkgs/development/libraries/allegro/default.nix
@@ -1,7 +1,9 @@
 { stdenv, fetchurl, texinfo, libXext, xextproto, libX11, xproto
-, libXpm, libXt, libXcursor, alsaLib, cmake, zlib, libpng, libvorbis
+, libXpm, libXt, libXcursor, cmake, zlib, libpng, libvorbis
 , libXxf86dga, libXxf86misc, xf86dgaproto, xf86miscproto
-, xf86vidmodeproto, libXxf86vm, openal, mesa }:
+, xf86vidmodeproto, libXxf86vm, openal, mesa
+, alsaLib ? null
+, AppKit ? null }:
 
 stdenv.mkDerivation rec {
   name = "allegro-${version}";
@@ -14,8 +16,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     texinfo libXext xextproto libX11 xproto libXpm libXt libXcursor
-    alsaLib cmake zlib libpng libvorbis libXxf86dga libXxf86misc
+    cmake zlib libpng libvorbis libXxf86dga libXxf86misc
     xf86dgaproto xf86miscproto xf86vidmodeproto libXxf86vm openal mesa
+  ] ++ stdenv.lib.optionals stdenv.isLinux [
+    alsaLib
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [
+    AppKit
   ];
 
   cmakeFlags = [ "-DCMAKE_SKIP_RPATH=ON" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f821840a8190..e27e57d92d68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6375,7 +6375,9 @@ let
 
   agg = callPackage ../development/libraries/agg { };
 
-  allegro = callPackage ../development/libraries/allegro {};
+  allegro = callPackage ../development/libraries/allegro {
+    inherit (darwin.apple_sdk.frameworks) AppKit;
+  };
   allegro5 = callPackage ../development/libraries/allegro/5.nix {};
   allegro5unstable = callPackage
     ../development/libraries/allegro/5-unstable.nix {};
