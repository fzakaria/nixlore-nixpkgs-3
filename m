From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnome-session: sort build inputs, remove makeWrapper
Date: Mon, 18 Jun 2018 12:11:14 +0000
Message-ID: <42159.patch.5dc13ed46b23@nixpkgs.nixlore.dev>
In-Reply-To: <42159@nixpkgs.nixlore.dev>
References: <42159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42159/commits/5dc13ed46b23f2bac23584272482bfdbabe5452b
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/core/gnome-session/default.nix    | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/gnome-session/default.nix b/pkgs/desktops/gnome-3/core/gnome-session/default.nix
index c7f4ac462df4..030414ff6241 100644
--- a/pkgs/desktops/gnome-3/core/gnome-session/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-session/default.nix
@@ -14,14 +14,30 @@ stdenv.mkDerivation rec {
   mesonFlags = [ "-Dsystemd=true" ];
 
   nativeBuildInputs = [
-    meson ninja pkgconfig gettext makeWrapper
-    xmlto libxslt docbook_xsl docbook_xml_dtd_412
-    wrapGAppsHook dbus # for DTD
+    dbus # for DTD
+    docbook_xml_dtd_412
+    docbook_xsl
+    gettext
+    libxslt
+    meson
+    ninja
+    pkgconfig
+    wrapGAppsHook
+    xmlto
   ];
 
   buildInputs = [
-    glib gtk libICE gnome-desktop json-glib xorg.xtrans gnome3.defaultIconTheme
-    gnome3.gnome-settings-daemon gsettings-desktop-schemas systemd epoxy
+    epoxy
+    glib
+    gnome-desktop
+    gnome3.defaultIconTheme
+    gnome3.gnome-settings-daemon
+    gsettings-desktop-schemas
+    gtk
+    json-glib
+    libICE
+    systemd
+    xorg.xtrans
   ];
 
   postPatch = ''
