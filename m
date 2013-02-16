From: "Domen Kozar" <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add nasm to xbmc dependencies
Date: Sat, 16 Feb 2013 22:28:41 +0000
Message-ID: <318.patch.6506f9b070d0@nixpkgs.nixlore.dev>
In-Reply-To: <318@nixpkgs.nixlore.dev>
References: <318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318/commits/6506f9b070d02144fa9d708f77b41b02b0b21cbc
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/xbmc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/xbmc/default.nix b/pkgs/applications/video/xbmc/default.nix
index 4c5dc25cf9ca..96423a52369d 100644
--- a/pkgs/applications/video/xbmc/default.nix
+++ b/pkgs/applications/video/xbmc/default.nix
@@ -13,7 +13,7 @@
 , ffmpeg, libmpeg2, libsamplerate, libmad
 , libogg, libvorbis, flac
 , lzo, libcdio, libmodplug, libass
-, sqlite, mysql
+, sqlite, mysql, nasm
 , curl, bzip2, zip, unzip, glxinfo, xdpyinfo
 , dbus_libs ? null, dbusSupport ? true
 , udev, udevSupport ? true
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
       ffmpeg libmpeg2 libsamplerate libmad
       libogg libvorbis flac
       lzo libcdio libmodplug libass
-      sqlite mysql
+      sqlite mysql nasm
       curl bzip2 zip unzip glxinfo xdpyinfo
     ]
     ++ lib.optional dbusSupport dbus_libs
