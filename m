From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/73] fix: add dep
Date: Tue, 26 Nov 2019 03:11:11 +0000
Message-ID: <74242.patch.4d76913c8f97@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/4d76913c8f97da2b22c59cf4843a070a2fb68d70
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 3dba8c5aa956..367df0ffafab 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "0sv7nqd1l6c727qj30dcgdkvfh1wxpszpgmbdyh58ilmc8xklnqd";
   };
 
-  buildInputs = [ python3 atk cacert cinnamon-desktop cinnamon-menus cjs dbus-glib gdk-pixbuf glib gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
+  buildInputs = [ (python3.withPackages (pp: with pp; [ setproctitle ])) atk cacert cinnamon-desktop cinnamon-menus cjs dbus-glib gdk-pixbuf glib gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
   nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool gnome2.gtkdoc gobject-introspection ];
 
   autoreconfPhase = ''
