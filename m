From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] vdr: sorted native build tools out
Date: Sat, 25 Nov 2017 22:28:34 +0000
Message-ID: <32050.patch.1a11aeaf7727@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/1a11aeaf772760b75f7a59a016e4013845f14af1
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/default.nix | 18 ++++++++++--------
 pkgs/applications/video/vdr/plugins.nix | 11 +++++++----
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
index 210991c086a5..67886729bf67 100644
--- a/pkgs/applications/video/vdr/default.nix
+++ b/pkgs/applications/video/vdr/default.nix
@@ -12,8 +12,7 @@ let
   mkPlugin = name: stdenv.mkDerivation {
     name = "vdr-${name}-${version}";
     inherit (vdr) src;
-    buildInputs = [ gettext vdr ];
-    nativeBuildInputs = [ pkgconfig ];
+    buildInputs = [ vdr ];
     preConfigure = "cd PLUGINS/src/${name}";
     installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
   };
@@ -31,15 +30,18 @@ let
 
     postPatch = "substituteInPlace Makefile --replace libsystemd-daemon libsystemd";
 
-    buildInputs = [ fontconfig libjpeg libcap freetype perl ]
-      ++ stdenv.lib.optional enableSystemd systemd
-      ++ stdenv.lib.optional enableBidi fribidi;
+    buildInputs = [ fontconfig libjpeg libcap freetype ]
+    ++ stdenv.lib.optional enableSystemd systemd
+    ++ stdenv.lib.optional enableBidi fribidi;
 
     buildFlags = [ "vdr" "i18n" ]
-      ++ stdenv.lib.optional enableSystemd "SDNOTIFY=1"
-      ++ stdenv.lib.optional enableBidi "BIDI=1";
+    ++ stdenv.lib.optional enableSystemd "SDNOTIFY=1"
+    ++ stdenv.lib.optional enableBidi "BIDI=1";
 
-    propagatedBuildInputs = [ pkgconfig gettext ];
+    nativeBuildInputs = [ perl ];
+
+    # plugins uses the same build environment as vdr
+    propagatedNativeBuildInputs = [ pkgconfig gettext ];
 
     installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
 
diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index 9b6df9bc63ed..c04c22cc3fad 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchgit, vdr, pkgconfig, gettext, ffmpeg_2, alsaLib, fetchFromGitHub
+{ stdenv, fetchurl, fetchgit, vdr, ffmpeg_2, alsaLib, fetchFromGitHub
 , libvdpau, libxcb, xcbutilwm, graphicsmagick, libav, pcre, xorgserver, ffmpeg
 , libiconv, boost, libgcrypt, perl, utillinux, groff, libva, xorg }:
 {
@@ -128,14 +128,17 @@
       done
     '';
 
-    buildInputs = [
-      vdr
-      pcre
+    nativeBuildInputs = [
       perl # for pod2man and pos2html
       utillinux
       groff
     ];
 
+    buildInputs = [
+      vdr
+      pcre
+    ];
+
     buildFlags = [
       "SENDMAIL="
       "REGEXLIB=pcre"
