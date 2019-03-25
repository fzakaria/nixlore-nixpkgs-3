From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] evince: enable nautlius extension
Date: Mon, 25 Mar 2019 14:48:05 +0000
Message-ID: <58259.patch.db73bac3dd74@nixpkgs.nixlore.dev>
In-Reply-To: <58259@nixpkgs.nixlore.dev>
References: <58259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58259/commits/db73bac3dd74daa0425c6bff9240cb863a9592c5
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/evince/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/core/evince/default.nix b/pkgs/desktops/gnome-3/core/evince/default.nix
index 0765625072b1..f7e566f7ff62 100644
--- a/pkgs/desktops/gnome-3/core/evince/default.nix
+++ b/pkgs/desktops/gnome-3/core/evince/default.nix
@@ -2,6 +2,7 @@
 , glib, gtk3, pango, atk, gdk_pixbuf, shared-mime-info, itstool, gnome3
 , poppler, ghostscriptX, djvulibre, libspectre, libarchive, libsecret, wrapGAppsHook
 , librsvg, gobject-introspection, yelp-tools, gspell, adwaita-icon-theme, gsettings-desktop-schemas
+, nautilus
 , libgxps
 , gst_all_1
 , recentListSize ? null # 5 is not enough, allow passing a different number
@@ -32,12 +33,12 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas
     poppler ghostscriptX djvulibre libspectre libarchive
     libsecret librsvg adwaita-icon-theme gspell
+    nautilus
   ] ++ stdenv.lib.optional supportXPS libgxps
     ++ stdenv.lib.optionals supportMultimedia (with gst_all_1; [
       gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav ]);
 
   configureFlags = [
-    "--disable-nautilus" # Do not build nautilus plugin
     "--enable-ps"
     "--enable-introspection"
     (if supportXPS then "--enable-xps" else "--disable-xps")
