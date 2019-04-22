From: "Benedikt Heine" <bebe@bebehei.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: add libnotify as dependency
Date: Mon, 22 Apr 2019 12:29:09 +0000
Message-ID: <60020.patch.7a5dcb74215f@nixpkgs.nixlore.dev>
In-Reply-To: <60020@nixpkgs.nixlore.dev>
References: <60020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60020/commits/7a5dcb74215f6b261a2e6d8f9f7e49ff6ac9a691
X-GitHub-Login: bebehei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option "Show desktop notification when the song changes" will only
work, when libnotify is available in spotify.
---
 pkgs/applications/audio/spotify/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
index 060c1dc5d4dd..6e926fe11c3d 100644
--- a/pkgs/applications/audio/spotify/default.nix
+++ b/pkgs/applications/audio/spotify/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, stdenv, squashfsTools, xorg, alsaLib, makeWrapper, openssl, freetype
-, glib, pango, cairo, atk, gdk_pixbuf, gtk2, cups, nspr, nss, libpng
+, glib, pango, cairo, atk, gdk_pixbuf, gtk2, cups, nspr, nss, libpng, libnotify
 , libgcrypt, systemd, fontconfig, dbus, expat, ffmpeg_3, curl, zlib, gnome3
 , at-spi2-atk
 }:
@@ -36,6 +36,7 @@ let
     glib
     gtk2
     libgcrypt
+    libnotify
     libpng
     nss
     pango
