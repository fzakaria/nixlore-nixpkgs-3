From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpv: make an example use-flag
Date: Wed, 20 Feb 2019 22:01:00 +0000
Message-ID: <56110.patch.4a93fb7d91a9@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110/commits/4a93fb7d91a99be5b5b2af9fd883b783e8220cea
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 66fc1645e9a1..2917e8261f0c 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -33,7 +33,7 @@
 , dvdnavSupport      ? stdenv.isLinux, libdvdnav     ? null
 , dvdreadSupport     ? stdenv.isLinux, libdvdread    ? null
 , libpngSupport      ? true,           libpng        ? null
-, pulseSupport       ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
+, libpulseaudio ? null
 , rubberbandSupport  ? stdenv.isLinux, rubberband ? null
 , screenSaverSupport ? true,           libXScrnSaver ? null
 , sdl2Support        ? true,           SDL2          ? null
@@ -48,6 +48,8 @@
 , jackaudioSupport   ? false,          libjack2      ? null
 , openalSupport      ? false,          openalSoft    ? null
 , vapoursynthSupport ? false,          vapoursynth   ? null
+}: {
+  pulseaudio ? stdenv.isLinux
 }:
 
 with stdenv.lib;
@@ -68,7 +70,7 @@ assert dvdreadSupport     -> available libdvdread;
 assert jackaudioSupport   -> available libjack2;
 assert libpngSupport      -> available libpng;
 assert openalSupport      -> available openalSoft;
-assert pulseSupport       -> available libpulseaudio;
+assert pulseaudio -> available libpulseaudio;
 assert rubberbandSupport  -> available rubberband;
 assert screenSaverSupport -> available libXScrnSaver;
 assert sdl2Support        -> available SDL2;
@@ -153,7 +155,7 @@ in stdenv.mkDerivation rec {
     ++ optional jackaudioSupport   libjack2
     ++ optional libpngSupport      libpng
     ++ optional openalSupport      openalSoft
-    ++ optional pulseSupport       libpulseaudio
+    ++ optional pulseaudio libpulseaudio
     ++ optional rubberbandSupport  rubberband
     ++ optional screenSaverSupport libXScrnSaver
     ++ optional sdl2Support        SDL2
