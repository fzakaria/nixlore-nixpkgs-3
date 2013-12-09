From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] correct so we can have a good patch
Date: Mon, 09 Dec 2013 10:35:25 +0000
Message-ID: <1346.patch.dc0f9bf5a33d@nixpkgs.nixlore.dev>
In-Reply-To: <1346@nixpkgs.nixlore.dev>
References: <1346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1346/commits/dc0f9bf5a33d16a368eac1b399d2d0796f1ef296
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-session.nix | 44 ---------------------
 1 file changed, 44 deletions(-)
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon-session.nix

diff --git a/pkgs/desktops/cinnamon/cinnamon-session.nix b/pkgs/desktops/cinnamon/cinnamon-session.nix
deleted file mode 100644
index 30b78ba143ad..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon-session.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, autoreconfHook, glib, gettext, gnome_common, gtk3, dbus_glib, 
-upower, json_glib,intltool, systemd, hicolor_icon_theme, cinnamon-session}:
-
-let
-  version = "2.0.6";
-in
-stdenv.mkDerivation {
-  name = "cinnamon-session-${version}";
-  
-  src = fetchurl {
-    url = "http://github.com/linuxmint/cinnamon-session/archive/${version}.tar.gz";
-    sha256 = "0rs5w7npj3wf3gkk3sfb83awks2h7vjd6cz8mvfgbh6m3grn66l3";
-  };
-  
-  
-  configureFlags = "--disable-schemas-compile --enable-systemd --disable-gconf" ; 
-
-  patches = [ ./remove-sessionmigration.patch ./timeout.patch]; 
-
-  buildInputs = [
-    pkgconfig autoreconfHook
-    glib gettext gnome_common
-    gtk3 dbus_glib upower json_glib
-    intltool systemd 
-   ];
-
-  preBuild = "patchShebangs ./scripts";
-
-  
-  postInstall  = ''
-     ${glib}/bin/glib-compile-schemas $out/share/glib-2.0/schemas/
-     rm $out/share/icons/hicolor/icon-theme.cache
-   '';
- 
- meta = {
-    homepage = "http://cinnamon.linuxmint.com";
-    description = "the cinnamon session files " ;
-
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.roelof ];
-  };
-}
-
-
