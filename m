From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vlc: Add support for decklink
Date: Wed, 24 Sep 2014 06:13:37 +0000
Message-ID: <4248.patch.010dde5b154b@nixpkgs.nixlore.dev>
In-Reply-To: <4248@nixpkgs.nixlore.dev>
References: <4248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4248/commits/010dde5b154bd735614771b3f070cb91a2e24117
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vlc/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index 71db3d40a46f..ffefe4407777 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -7,8 +7,16 @@
 , libmtp, unzip, taglib, libkate, libtiger, libv4l, samba, liboggz
 , libass, libva, libdvbpsi, libdc1394, libraw1394, libopus
 , libvdpau
+, decklink-sdk ? null
 }:
 
+with stdenv.lib;
+let
+  decklinkOS = if hasSuffix "linux" stdenv.system then "Linux"
+    else if hasSuffix "darwin" stdenv.system then "Mac"
+    else "Win";
+in
+
 stdenv.mkDerivation rec {
   name = "vlc-${version}";
   version = "2.1.5";
@@ -36,7 +44,9 @@ stdenv.mkDerivation rec {
       "--enable-dc1394"
       "--enable-ncurses"
       "--enable-vdpau"
-    ];
+    ]
+    ++ optional (decklink-sdk != null)
+      "--with-decklink-sdk=${decklink-sdk}/${decklinkOS}";
 
   preConfigure = ''sed -e "s@/bin/echo@echo@g" -i configure'';
 
@@ -48,7 +58,7 @@ stdenv.mkDerivation rec {
       ${freefont_ttf}/share/fonts/truetype/FreeSerifBold.ttf
   '';
 
-  meta = with stdenv.lib; {
+  meta = {
     description = "Cross-platform media player and streaming server";
     homepage = http://www.videolan.org/vlc/;
     platforms = platforms.linux;
