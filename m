From: "Roelof Wobben" <r.wobben@home.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] new package: cinnamon-settings-daemon
Date: Fri, 11 Apr 2014 14:47:09 +0000
Message-ID: <2205.patch.95e90c1cd4b4@nixpkgs.nixlore.dev>
In-Reply-To: <2205@nixpkgs.nixlore.dev>
References: <2205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2205/commits/95e90c1cd4b45f2ee6742bbcdb4b25d6ae8758f1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-settings-daemon.nix     | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon.nix
index f0b9eb5e665d..d8d46347efcd 100644
--- a/pkgs/desktops/cinnamon/cinnamon-settings-daemon.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-settings-daemon.nix
@@ -1,6 +1,7 @@
  
 { stdenv, fetchurl, pkgconfig, autoreconfHook, glib, gettext, gnome_common, cinnamon-desktop, intltool, gtk3, 
-libnotify, lcms2, libxklavier, gnome3}:
+libnotify, lcms2, libxklavier, libgnomekbd, libcanberra, pulseaudio, upower, libcanberra_gtk3, colord,
+systemd, libxslt, docbook_xsl}:
 
 let
   version = "2.0.10";
@@ -13,7 +14,8 @@ stdenv.mkDerivation {
     sha256 = "10r75xsngb7ipv9fy07dyfb256bqybzcxbwny60sgjhrksk3v9mg";
   };
 
-
+  NIX_CFLAGS_COMPILE = "-I${glib}/include/gio-unix-2.0";
+  
   configureFlags = "--enable-systemd" ;
 
   patches = [ ./systemd-support.patch ./automount-plugin.patch ./dpms.patch];
@@ -22,22 +24,15 @@ stdenv.mkDerivation {
     pkgconfig autoreconfHook
     glib gettext gnome_common
     intltool gtk3 libnotify lcms2
-    gnome3.libgnomekbd libxklavier
-    cinnamon-desktop/*gschemas*/
-   
+    libgnomekbd libxklavier colord
+    libcanberra pulseaudio upower
+    libcanberra_gtk3 cinnamon-desktop
+    systemd libxslt docbook_xsl
    ];
 
   preBuild = "patchShebangs ./scripts";
 
 
-  postFixup  = ''
-    rm $out/share/icons/hicolor/icon-theme.cache
-
-    for f in "$out"/bin/*; do
-      wrapProgram "$f" --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
-    done
-  '';
-
   meta = {
     homepage = "http://cinnamon.linuxmint.com";
     description = "The cinnamon session files" ;
