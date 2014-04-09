From: =?utf-8?q?=E5=AE=8B=E6=96=87=E6=AD=A6?= <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst-plugins-bad: build with fluidsynth instead of timidity
Date: Wed, 09 Apr 2014 07:57:30 +0000
Message-ID: <2180.patch.98008b2ad46a@nixpkgs.nixlore.dev>
In-Reply-To: <2180@nixpkgs.nixlore.dev>
References: <2180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2180/commits/98008b2ad46a08a01c4e94ef6acba876a6419c4d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index eed4c12f2547..a85720c5cff9 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -3,7 +3,7 @@
 , faad2, libass, libkate, libmms
 , libmodplug, mpeg2dec, mpg123 
 , openjpeg, libopus, librsvg
-, timidity, libvdpau, wayland
+, fluidsynth, libvdpau, wayland
 , libwebp, xvidcore, gnutls
 }:
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     faad2 libass libkate libmms
     libmodplug mpeg2dec mpg123 
     openjpeg libopus librsvg
-    timidity libvdpau wayland
+    fluidsynth libvdpau wayland
     libwebp xvidcore gnutls
   ] ++ stdenv.lib.optional faacSupport faac;
 }
