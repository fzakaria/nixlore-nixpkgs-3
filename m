From: "Roelof Wobben" <r.wobben@home.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] changed cinnamon-settings-daemon: added gsettings-schemas
Date: Fri, 11 Apr 2014 14:47:10 +0000
Message-ID: <2205.patch.7c9c53f29b95@nixpkgs.nixlore.dev>
In-Reply-To: <2205@nixpkgs.nixlore.dev>
References: <2205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2205/commits/7c9c53f29b95296d991265410258e615973f7c0d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-settings-daemon.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon.nix
index d8d46347efcd..d60910f4c2bd 100644
--- a/pkgs/desktops/cinnamon/cinnamon-settings-daemon.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-settings-daemon.nix
@@ -1,7 +1,7 @@
  
 { stdenv, fetchurl, pkgconfig, autoreconfHook, glib, gettext, gnome_common, cinnamon-desktop, intltool, gtk3, 
 libnotify, lcms2, libxklavier, libgnomekbd, libcanberra, pulseaudio, upower, libcanberra_gtk3, colord,
-systemd, libxslt, docbook_xsl}:
+systemd, libxslt, docbook_xsl, makeWrapper, gsettings_desktop_schemas}:
 
 let
   version = "2.0.10";
@@ -27,10 +27,18 @@ stdenv.mkDerivation {
     libgnomekbd libxklavier colord
     libcanberra pulseaudio upower
     libcanberra_gtk3 cinnamon-desktop
-    systemd libxslt docbook_xsl
+    systemd libxslt docbook_xsl makeWrapper
+    gsettings_desktop_schemas
    ];
 
   preBuild = "patchShebangs ./scripts";
+  
+  postFixup  = ''
+    
+    for f in "$out"/libexec/*; do
+      wrapProgram "$f" --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
+    done
+  '';
 
 
   meta = {
