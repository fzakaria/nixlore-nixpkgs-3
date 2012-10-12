From: "Eduard Carreras" <ecarreras@gisce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Remove themes, not working for now
Date: Fri, 12 Oct 2012 07:58:01 +0000
Message-ID: <150.patch.c322dc6844f2@nixpkgs.nixlore.dev>
In-Reply-To: <150@nixpkgs.nixlore.dev>
References: <150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150/commits/c322dc6844f267bd5a87298b42525f0ef6d52480
X-GitHub-Login: ecarreras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce-4.8/art/xfce4-themes.nix | 18 ------------------
 pkgs/desktops/xfce-4.8/default.nix          |  2 --
 2 files changed, 20 deletions(-)
 delete mode 100644 pkgs/desktops/xfce-4.8/art/xfce4-themes.nix

diff --git a/pkgs/desktops/xfce-4.8/art/xfce4-themes.nix b/pkgs/desktops/xfce-4.8/art/xfce4-themes.nix
deleted file mode 100644
index b462b3ccd7b6..000000000000
--- a/pkgs/desktops/xfce-4.8/art/xfce4-themes.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, intltool, gtk }:
-
-stdenv.mkDerivation rec {
-  name = "xfwm4-themes-4.10.0";
-  
-  src = fetchurl {
-    url = "http://archive.xfce.org/src/art/xfwm4-themes/4.10/${name}.tar.bz2";
-    sha256 = "0xfmdykav4rf6gdxbd6fhmrfrvbdc1yjihz7r7lba0wp1vqda51j";
-  };
-
-  buildInputs = [ pkgconfig intltool gtk ];
-
-  meta = {
-    homepage = http://www.xfce.org/;
-    description = "Themes for Xfce";
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/xfce-4.8/default.nix b/pkgs/desktops/xfce-4.8/default.nix
index 0788b00a2a0d..c20e42d20196 100644
--- a/pkgs/desktops/xfce-4.8/default.nix
+++ b/pkgs/desktops/xfce-4.8/default.nix
@@ -83,8 +83,6 @@ rec {
   #### ART
 
   xfce4icontheme = callPackage ./art/xfce4-icon-theme.nix { };
-  xfce4themes = callPackage ./art/xfce4-themes.nix {};
-
 
   #### PANEL PLUGINS
   
