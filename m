From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zoom-us: 2.0.123200.0405 -> 2.1.103753.0521
Date: Tue, 29 May 2018 17:03:37 +0000
Message-ID: <41215.patch.d79842729ca2@nixpkgs.nixlore.dev>
In-Reply-To: <41215@nixpkgs.nixlore.dev>
References: <41215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41215/commits/d79842729ca205931f9a84c84f5d476094453ac9
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix  | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 692a43629355..dd516b6a7341 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -1,19 +1,21 @@
 { stdenv, fetchurl, system, makeWrapper, makeDesktopItem,
   alsaLib, dbus, glib, fontconfig, freetype, libpulseaudio,
-  utillinux, zlib, xorg, udev, sqlite, expat, libv4l, procps, libGL }:
+  utillinux, zlib, xorg, udev, sqlite, expat, libv4l, procps, libGL,
+  nss, nspr }:
 
 let
 
-  version = "2.0.123200.0405";
+  version = "2.1.103753.0521";
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${version}/zoom_x86_64.tar.xz";
-      sha256 = "1ifwa2xf5mw1ll2j1f39qd7mpyxpc6xj3650dmlnxf525dsm573z";
+      sha256 = "17ph0gi8x4h24afczvfj9dvcy737mjq7zzblh6ysfdqzbqb1bpjj";
     };
   };
 
 in stdenv.mkDerivation {
   name = "zoom-us-${version}";
+  inherit version;
 
   src = srcs.${system};
 
@@ -32,6 +34,8 @@ in stdenv.mkDerivation {
     sqlite
     utillinux
     udev
+    nspr
+    nss
 
     xorg.libX11
     xorg.libSM
