From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: make libXcursor available at runtime for toolkit=lucid
Date: Thu, 06 Dec 2018 05:49:04 +0000
Message-ID: <51609.patch.13245ec73b42@nixpkgs.nixlore.dev>
In-Reply-To: <51609@nixpkgs.nixlore.dev>
References: <51609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51609/commits/13245ec73b428544f098d90b7980f9099bd4e2e2
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libX11 dynamically loads libXcursor at runtime, but only if the loader
knows how to find it.  This fixes mouse cursor sizes & themes for X11
emacs builds that do not use GTK.
---
 pkgs/applications/editors/emacs/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 948d8cb98672..2ba35a43ad54 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -2,6 +2,7 @@
 , pkgconfig, gettext, libXft, dbus, libpng, libjpeg, libungif
 , libtiff, librsvg, gconf, libxml2, imagemagick, gnutls, libselinux
 , alsaLib, cairo, acl, gpm, cf-private, AppKit, GSS, ImageIO, m17n_lib, libotf
+, xorg, makeWrapper
 , systemd ? null
 , withX ? !stdenv.isDarwin
 , withNS ? stdenv.isDarwin
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
 
   CFLAGS = "-DMAC_OS_X_VERSION_MAX_ALLOWED=101200";
 
-  nativeBuildInputs = [ pkgconfig ]
+  nativeBuildInputs = [ pkgconfig makeWrapper ]
     ++ lib.optionals srcRepo [ autoconf automake texinfo ]
     ++ lib.optional (withX && (withGTK3 || withXwidgets)) wrapGAppsHook;
 
@@ -115,6 +116,8 @@ stdenv.mkDerivation rec {
   '' + lib.optionalString withNS ''
     mkdir -p $out/Applications
     mv nextstep/Emacs.app $out/Applications
+  '' + lib.optionalString (withX && toolkit == "lucid") ''
+    wrapProgram $out/bin/emacs --prefix LD_LIBRARY_PATH : ${xorg.libXcursor}/lib
   '';
 
   meta = with stdenv.lib; {
