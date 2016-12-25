From: "Matthew Daiter" <mdaiter8121@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxGTK28: repairing package for Darwin 10.6
Date: Sun, 25 Dec 2016 16:45:40 +0000
Message-ID: <21410.patch.21bf5c4865e0@nixpkgs.nixlore.dev>
In-Reply-To: <21410@nixpkgs.nixlore.dev>
References: <21410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21410/commits/21bf5c4865e0c5436ab9b46548ac44b424b68f47
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxGTK-2.8/default.nix | 8 ++++++--
 pkgs/top-level/all-packages.nix                  | 1 +
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wxGTK-2.8/default.nix b/pkgs/development/libraries/wxGTK-2.8/default.nix
index c4530da54531..e4404e02c3ef 100644
--- a/pkgs/development/libraries/wxGTK-2.8/default.nix
+++ b/pkgs/development/libraries/wxGTK-2.8/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, pkgconfig, gtk2, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
 , gstreamer, gst_plugins_base, GConf, libX11, cairo
-, withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true,
+, withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true
+, Carbon ? null, Cocoa ? null, CoreServices ? null
 }:
 
 assert withMesa -> mesa != null;
@@ -17,7 +18,8 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ gtk2 libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer gst_plugins_base GConf libX11 cairo ]
-    ++ optional withMesa mesa;
+    ++ optional withMesa mesa
+    ++ optionals stdenv.isDarwin [ Carbon Cocoa CoreServices ];
 
   nativeBuildInputs = [ pkgconfig ];
 
@@ -43,6 +45,8 @@ stdenv.mkDerivation rec {
   # Work around a bug in configure.
   NIX_CFLAGS_COMPILE = [ "-DHAVE_X11_XLIB_H=1" "-lX11" "-lcairo" ];
 
+  NIX_LDFLAGS = optionalString stdenv.isDarwin "-framework CoreServices";
+
   preConfigure = "
     substituteInPlace configure --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
     substituteInPlace configure --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c204a37c8399..91074c1c88fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9655,6 +9655,7 @@ in
 
   wxGTK28 = callPackage ../development/libraries/wxGTK-2.8 {
     inherit (gnome2) GConf;
+    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa CoreServices;
     withMesa = lib.elem system lib.platforms.mesaPlatforms;
   };
 
