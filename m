From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gummi: cleanup
Date: Fri, 13 Oct 2017 22:07:02 +0000
Message-ID: <30398.patch.7981ed5d3597@nixpkgs.nixlore.dev>
In-Reply-To: <30398@nixpkgs.nixlore.dev>
References: <30398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30398/commits/7981ed5d3597dc2c7adc3e16f5fbd9a9aebca8f9
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gummi/default.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/gummi/default.nix b/pkgs/applications/misc/gummi/default.nix
index 84e13b980270..5fdb8985bbbb 100644
--- a/pkgs/applications/misc/gummi/default.nix
+++ b/pkgs/applications/misc/gummi/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, fetchFromGitHub, pkgs, makeWrapper }:
+{ stdenv, fetchFromGitHub, pkgs, makeWrapper
+, glib, gnome2, gnome3, gtk2-x11, gtkspell2, poppler
+, pkgconfig, intltool, autoreconfHook, wrapGAppsHook
+}:
 
 stdenv.mkDerivation rec {
   version = "0.6.6";
@@ -11,17 +14,21 @@ stdenv.mkDerivation rec {
     sha256 = "1vw8rhv8qj82l6l22kpysgm9mxilnki2kjmvxsnajbqcagr6s7cn";
   };
 
-  nativeBuildInputs = with pkgs; [ pkgconfig intltool autoreconfHook makeWrapper ];
-  buildInputs = with pkgs; [ glib gnome2.gtksourceview gnome2.pango gtk2-x11 gtkspell2 poppler ];
+  nativeBuildInputs = [
+    pkgconfig intltool autoreconfHook makeWrapper wrapGAppsHook
+  ];
+  buildInputs = [
+    glib gnome2.gtksourceview gnome2.pango gtk2-x11 gtkspell2 poppler
+    gnome3.defaultIconTheme
+  ];
 
-  preFixup = ''
-    wrapProgram "$out/bin/gummi" \
-      --prefix XDG_DATA_DIRS : "${pkgs.gnome2.gtksourceview}/share"
+  preConfigure = ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${pkgs.gnome2.gtksourceview}/share")
   '';
 
   postInstall = ''
     install -Dpm644 COPYING $out/share/licenses/$name/COPYING
-    '';
+  '';
 
   meta = {
     homepage = http://gummi.midnightcoding.org/;
