From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxkb: Split into multiple outputs
Date: Sun, 29 May 2016 16:36:37 +0000
Message-ID: <15809.patch.84003b70b6a2@nixpkgs.nixlore.dev>
In-Reply-To: <15809@nixpkgs.nixlore.dev>
References: <15809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15809/commits/84003b70b6a2e38f8445748f38970a048fe8355c
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also adding myself as a maintainer as I'm the original author of the
derivation.
---
 pkgs/applications/misc/xxkb/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/xxkb/default.nix b/pkgs/applications/misc/xxkb/default.nix
index 8d46738327ff..6d96278356df 100644
--- a/pkgs/applications/misc/xxkb/default.nix
+++ b/pkgs/applications/misc/xxkb/default.nix
@@ -18,12 +18,14 @@ stdenv.mkDerivation rec {
     libX11 libXt libXext libXpm
   ] ++ stdenv.lib.optional svgSupport [ librsvg glib gdk_pixbuf pkgconfig ];
 
+  outputs = [ "out" "man" ];
+
   configurePhase = ''
     xmkmf ${stdenv.lib.optionalString svgSupport "-DWITH_SVG_SUPPORT"}
   '';
 
   preBuild = ''
-    makeFlagsArray=( BINDIR=$out/bin PIXMAPDIR=$out/share/xxkb XAPPLOADDIR=$out/etc/X11/app-defaults MANDIR=$out/man )
+    makeFlagsArray=( BINDIR=$out/bin PIXMAPDIR=$out/share/xxkb XAPPLOADDIR=$out/etc/X11/app-defaults MANDIR=$man/share/man )
   '';
 
   installTargets = "install install.man";
@@ -32,6 +34,7 @@ stdenv.mkDerivation rec {
     description = "A keyboard layout indicator and switcher";
     homepage = "http://xxkb.sourceforge.net/";
     license = stdenv.lib.licenses.artistic2;
+    maintainers = with stdenv.lib.maintainers; [ rasendubi ];
     platforms = stdenv.lib.platforms.linux;
   };
-}
\ No newline at end of file
+}
