From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/41] gnome2.metacity: drop
Date: Wed, 08 Aug 2018 08:45:28 +0000
Message-ID: <44689.patch.27a938b4147d@nixpkgs.nixlore.dev>
In-Reply-To: <44689@nixpkgs.nixlore.dev>
References: <44689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44689/commits/27a938b4147d328da163735ba838d2920a0bdd9a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-2/default.nix              |  2 --
 .../gnome-2/desktop/metacity/default.nix       | 18 ------------------
 2 files changed, 20 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/desktop/metacity/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index f31e531b9079..73e93109c494 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -93,8 +93,6 @@ let overridden = set // overrides; set = with overridden; {
 
   zenity = callPackage ./desktop/zenity { };
 
-  metacity = callPackage ./desktop/metacity { };
-
   gnome_menus = callPackage ./desktop/gnome-menus { };
 
   gnome-desktop = callPackage ./desktop/gnome-desktop { };
diff --git a/pkgs/desktops/gnome-2/desktop/metacity/default.nix b/pkgs/desktops/gnome-2/desktop/metacity/default.nix
deleted file mode 100644
index 95dd97568f46..000000000000
--- a/pkgs/desktops/gnome-2/desktop/metacity/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, glib, gtk, libXcomposite, libXcursor, libXdamage
-, libcanberra-gtk2, intltool, GConf, startup_notification, zenity, gnome-doc-utils
-, gsettings-desktop-schemas }:
-
-stdenv.mkDerivation {
-  name = "metacity-2.30.3";
-
-  src = fetchurl {
-    url = mirror://gnome/sources/metacity/2.30/metacity-2.30.3.tar.bz2;
-    sha256 = "1p8qzj967mmlwdl6gv9vb2vzs19czvivl0sd337lgr55iw0qgy08";
-  };
-
-  buildInputs =
-    [ pkgconfig glib gtk libXcomposite libXcursor libXdamage libcanberra-gtk2
-      intltool GConf startup_notification zenity gnome-doc-utils
-      gsettings-desktop-schemas
-    ];
-}
