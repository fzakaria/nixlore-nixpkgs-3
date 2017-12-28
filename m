From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade xfce4-terminal to v0.8.6
Date: Thu, 28 Dec 2017 23:54:22 +0000
Message-ID: <33154.patch.2d650abd0d83@nixpkgs.nixlore.dev>
In-Reply-To: <33154@nixpkgs.nixlore.dev>
References: <33154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33154/commits/2d650abd0d837b59894871d558e9972fd0292847
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/terminal.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/terminal.nix b/pkgs/desktops/xfce/applications/terminal.nix
index ad1727da3b93..3910d7fe87fa 100644
--- a/pkgs/desktops/xfce/applications/terminal.nix
+++ b/pkgs/desktops/xfce/applications/terminal.nix
@@ -1,20 +1,20 @@
-{ stdenv, fetchurl, pkgconfig, intltool, ncurses, gtk, vte, dbus_glib
-, exo, libxfce4util, libxfce4ui
+{ stdenv, fetchurl, pkgconfig, intltool, ncurses, dbus_glib
+, exo, libxfce4util, libxfce4ui_gtk3, gtk3, gnome3
 }:
 
 stdenv.mkDerivation rec {
   p_name  = "xfce4-terminal";
-  ver_maj = "0.6";
-  ver_min = "3";
+  ver_maj = "0.8";
+  ver_min = "6";
 
   src = fetchurl {
     url = "mirror://xfce/src/apps/${p_name}/${ver_maj}/${name}.tar.bz2";
-    sha256 = "023y0lkfijifh05yz8grimxadqpi98mrivr00sl18nirq8b4fbwi";
+    sha256 = "bc2a560409a0f0b666d1c557e991748b986ec27572a45ae88b0ee5a480d881d7";
   };
   name = "${p_name}-${ver_maj}.${ver_min}";
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ intltool exo gtk vte libxfce4util ncurses dbus_glib libxfce4ui ];
+  buildInputs = [ intltool exo gnome3.vte libxfce4util ncurses dbus_glib libxfce4ui_gtk3 gtk3 ];
 
   meta = {
     homepage = http://www.xfce.org/projects/terminal;
