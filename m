From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] lutris: Add gnome2/3 gtksourceview
Date: Sat, 23 Jun 2018 01:23:14 +0000
Message-ID: <42408.patch.6384e317c275@nixpkgs.nixlore.dev>
In-Reply-To: <42408@nixpkgs.nixlore.dev>
References: <42408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42408/commits/6384e317c2752686b34b9e020b596e1c2b6e68c7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 8b2c185a787f..7f821cb769e0 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -3,8 +3,8 @@
 
 let
   qt5Deps = with pkgs; with qt5; [ qtbase qtmultimedia ];
-  gnome2Deps = with pkgs; with gnome2; [ libglade gtkglext GConf ];
-  gnome3Deps = with pkgs; with gnome3; [ zenity ];
+  gnome2Deps = with pkgs; with gnome2; [ libglade gtkglext GConf gtksourceview ];
+  gnome3Deps = with pkgs; with gnome3; [ zenity gtksourceview ];
   python2Deps = with pkgs; with python2Packages; [ pygtk ];
 
   python3Deps = with pkgs; with python3Packages; [
@@ -30,7 +30,7 @@ let
     libjack2 libsamplerate libzip libmad libaio libcap libtiff libva libgphoto2
     libxslt libtxc_dxtn libsndfile giflib zlib glib alsaLib zziplib bash dbus
     keyutils zip cabextract freetype unzip coreutils readline gcc SDL SDL2 curl
-    graphite2 gtk2 gtk3 udev gtksourceview ncurses wayland
+    graphite2 gtk2 gtk3 udev ncurses wayland
 
     # Lutris
     gobjectIntrospection gdk_pixbuf pango openssl sqlite xterm
