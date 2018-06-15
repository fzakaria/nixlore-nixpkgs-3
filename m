From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] lutris: Add gnome2/3 gtksourceview
Date: Fri, 15 Jun 2018 18:19:21 +0000
Message-ID: <42075.patch.43525c95c0cc@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075/commits/43525c95c0ccd8a67a8de50ef7e5ffabcbb2fd3b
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
