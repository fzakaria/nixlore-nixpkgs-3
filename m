From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] vdr: use libva instead of obsolete libva-full
Date: Sat, 25 Nov 2017 22:28:32 +0000
Message-ID: <32050.patch.0907ed117ea8@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/0907ed117ea87f271db485469b3c4d8980430153
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index ec7d9ae38a9f..ceaab86686aa 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, fetchgit, vdr, pkgconfig, gettext, ffmpeg_2, alsaLib, fetchFromGitHub
 , libvdpau, libxcb, xcbutilwm, graphicsmagick, libav, pcre, xorgserver, ffmpeg
-, libiconv, boost, libgcrypt, perl, utillinux, groff, libva-full, xorg }:
+, libiconv, boost, libgcrypt, perl, utillinux, groff, libva, xorg }:
 {
   femon = stdenv.mkDerivation rec {
 
@@ -35,7 +35,7 @@
     ++ (with xorg; [ libxcb libX11 ])
     ++ [ alsaLib ]
     ++ [ libvdpau ] # vdpau
-    ++ [ libva-full ] # va-api
+    ++ [ libva ] # va-api
     ;
 
     makeFlags = [ "DESTDIR=$(out)" ];
