From: "Tim Nieradzik" <tim@metastack.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rxvt_unicode: create .desktop file
Date: Fri, 11 Nov 2016 18:29:33 +0000
Message-ID: <20347.patch.e8c35c8a7191@nixpkgs.nixlore.dev>
In-Reply-To: <20347@nixpkgs.nixlore.dev>
References: <20347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20347/commits/e8c35c8a71916eaecc3f37cdd88f54622d0448cc
X-GitHub-Login: tindzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/rxvt_unicode/default.nix             | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/rxvt_unicode/default.nix b/pkgs/applications/misc/rxvt_unicode/default.nix
index 69eda23b1433..db5288b6bbac 100644
--- a/pkgs/applications/misc/rxvt_unicode/default.nix
+++ b/pkgs/applications/misc/rxvt_unicode/default.nix
@@ -1,10 +1,29 @@
-{ stdenv, fetchurl, perlSupport, libX11, libXt, libXft, ncurses, perl,
-  fontconfig, freetype, pkgconfig, libXrender, gdkPixbufSupport, gdk_pixbuf,
-  unicode3Support }:
+{ stdenv, fetchurl, makeDesktopItem, perlSupport, libX11, libXt, libXft,
+  ncurses, perl, fontconfig, freetype, pkgconfig, libXrender,
+  gdkPixbufSupport, gdk_pixbuf, unicode3Support }:
 
 let
   pname = "rxvt-unicode";
   version = "9.22";
+
+  desktopItem = makeDesktopItem {
+    name = "${pname}";
+    exec = "urxvt";
+    icon = "utilities-terminal";
+    comment = meta.description;
+    desktopName = "URxvt";
+    genericName = "${pname}";
+    categories = "System;TerminalEmulator;";
+  };
+
+  meta = with stdenv.lib; {
+    description = "A clone of the well-known terminal emulator rxvt";
+    homepage = "http://software.schmorp.de/pkg/rxvt-unicode.html";
+    downloadPage = "http://dist.schmorp.de/rxvt-unicode/Attic/";
+    maintainers = [ maintainers.mornfall ];
+    platforms = platforms.unix;
+  };
+
 in
 
 stdenv.mkDerivation (rec {
@@ -47,13 +66,6 @@ stdenv.mkDerivation (rec {
   postInstall = ''
     mkdir -p $out/nix-support
     echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
+    cp -r ${desktopItem}/share/applications/ $out/share/
   '';
-
-  meta = {
-    description = "A clone of the well-known terminal emulator rxvt";
-    homepage = "http://software.schmorp.de/pkg/rxvt-unicode.html";
-    downloadPage = "http://dist.schmorp.de/rxvt-unicode/Attic/";
-    maintainers = [ stdenv.lib.maintainers.mornfall ];
-    platforms = stdenv.lib.platforms.unix;
-  };
 })
