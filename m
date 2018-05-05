From: "jD91mZM2" <me@krake.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add xfconf runtime dependency to xfce apps
Date: Sat, 05 May 2018 05:17:43 +0000
Message-ID: <39997.patch.0d5be095b1dc@nixpkgs.nixlore.dev>
In-Reply-To: <39997@nixpkgs.nixlore.dev>
References: <39997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39997/commits/0d5be095b1dc7b4cd56afb9e04075b15b6dc2d72
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/parole.nix              | 1 +
 pkgs/desktops/xfce/applications/ristretto.nix           | 1 +
 pkgs/desktops/xfce/applications/xfce4-mixer.nix         | 1 +
 pkgs/desktops/xfce/applications/xfce4-notifyd.nix       | 1 +
 pkgs/desktops/xfce/applications/xfce4-volumed-pulse.nix | 1 +
 pkgs/desktops/xfce/applications/xfce4-volumed.nix       | 1 +
 pkgs/desktops/xfce/core/thunar-build.nix                | 1 +
 pkgs/desktops/xfce/core/xfce4-appfinder.nix             | 1 +
 pkgs/desktops/xfce/core/xfce4-panel.nix                 | 1 +
 pkgs/desktops/xfce/core/xfce4-power-manager.nix         | 1 +
 pkgs/desktops/xfce/core/xfce4-settings.nix              | 1 +
 11 files changed, 11 insertions(+)

diff --git a/pkgs/desktops/xfce/applications/parole.nix b/pkgs/desktops/xfce/applications/parole.nix
index 3951c9deedc6..dc327a50259f 100644
--- a/pkgs/desktops/xfce/applications/parole.nix
+++ b/pkgs/desktops/xfce/applications/parole.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
     gtk dbus-glib libxfce4ui libxfce4util xfconf
     taglib libnotify
   ] ++ (with gst_all_1; [ gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav]);
+  propagatedUserEnvPkgs = [ xfconf ];
 
   configureFlags = [ "--with-gstreamer=1.0" ];
 
diff --git a/pkgs/desktops/xfce/applications/ristretto.nix b/pkgs/desktops/xfce/applications/ristretto.nix
index f849fbd20a73..9a48e3f35e6e 100644
--- a/pkgs/desktops/xfce/applications/ristretto.nix
+++ b/pkgs/desktops/xfce/applications/ristretto.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
     [ pkgconfig intltool libexif gtk dbus-glib exo libxfce4util
       libxfce4ui xfconf hicolor-icon-theme makeWrapper
     ];
+  propagatedUserEnvPkgs = [ xfconf ];
 
   postInstall = ''
     wrapProgram "$out/bin/ristretto" \
diff --git a/pkgs/desktops/xfce/applications/xfce4-mixer.nix b/pkgs/desktops/xfce/applications/xfce4-mixer.nix
index 93a7fad4918a..7ea49fb6a2ea 100644
--- a/pkgs/desktops/xfce/applications/xfce4-mixer.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-mixer.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     [ pkgconfig intltool glib gstreamer gtk
       libxfce4util libxfce4ui xfce4-panel xfconf libunique makeWrapper
     ] ++ gst_plugins;
+  propagatedUserEnvPkgs = [ xfconf ];
 
   postInstall =
     ''
diff --git a/pkgs/desktops/xfce/applications/xfce4-notifyd.nix b/pkgs/desktops/xfce/applications/xfce4-notifyd.nix
index a0856b6a6d7b..02570bc4f3e0 100644
--- a/pkgs/desktops/xfce/applications/xfce4-notifyd.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-notifyd.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ intltool libnotify gtk libxfce4util libxfce4ui xfconf ];
+  propagatedUserEnvPkgs = [ xfconf ];
 
   preFixup = ''
     rm $out/share/icons/hicolor/icon-theme.cache
diff --git a/pkgs/desktops/xfce/applications/xfce4-volumed-pulse.nix b/pkgs/desktops/xfce/applications/xfce4-volumed-pulse.nix
index 4344d34f13f6..c51cd8b76448 100644
--- a/pkgs/desktops/xfce/applications/xfce4-volumed-pulse.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-volumed-pulse.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
     ];
 
   nativeBuildInputs = [ pkgconfig ];
+  propagatedUserEnvPkgs = [ xfconf ];
 
   meta = with stdenv.lib; {
     homepage = https://launchpad.net/xfce4-volumed-pulse;
diff --git a/pkgs/desktops/xfce/applications/xfce4-volumed.nix b/pkgs/desktops/xfce/applications/xfce4-volumed.nix
index 8e4f952438fe..428662bd8e40 100644
--- a/pkgs/desktops/xfce/applications/xfce4-volumed.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-volumed.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     [ gstreamer gst_plugins_minimal gtk2
       keybinder xfconf libnotify
     ];
+  propagatedUserEnvPkgs = [ xfconf ];
 
   nativeBuildInputs = [ pkgconfig makeWrapper ];
 
diff --git a/pkgs/desktops/xfce/core/thunar-build.nix b/pkgs/desktops/xfce/core/thunar-build.nix
index 5f8cc71de851..c9ea9accf994 100644
--- a/pkgs/desktops/xfce/core/thunar-build.nix
+++ b/pkgs/desktops/xfce/core/thunar-build.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     gtk dbus-glib libstartup_notification libnotify libexif pcre udev
     exo libxfce4util xfconf xfce4-panel
   ];
+  propagatedUserEnvPkgs = [ xfconf ];
   # TODO: optionality?
 
   enableParallelBuilding = true;
diff --git a/pkgs/desktops/xfce/core/xfce4-appfinder.nix b/pkgs/desktops/xfce/core/xfce4-appfinder.nix
index d39708dd523f..77370843f014 100644
--- a/pkgs/desktops/xfce/core/xfce4-appfinder.nix
+++ b/pkgs/desktops/xfce/core/xfce4-appfinder.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [ pkgconfig intltool glib gtk libxfce4util libxfce4ui garcon xfconf ];
+  propagatedUserEnvPkgs = [ xfconf ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/desktops/xfce/core/xfce4-panel.nix b/pkgs/desktops/xfce/core/xfce4-panel.nix
index 17fd08faf69c..94611f42b22c 100644
--- a/pkgs/desktops/xfce/core/xfce4-panel.nix
+++ b/pkgs/desktops/xfce/core/xfce4-panel.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
       ++ optional withGtk3 gtk3;
 
   propagatedBuildInputs = [ (if withGtk3 then libxfce4ui_gtk3 else libxfce4ui) ];
+  propagatedUserEnvPkgs = [ xfconf ];
 
   configureFlags = optional withGtk3 "--enable-gtk3";
 
diff --git a/pkgs/desktops/xfce/core/xfce4-power-manager.nix b/pkgs/desktops/xfce/core/xfce4-power-manager.nix
index ffcc67bf0e9b..e1fb93feefd0 100644
--- a/pkgs/desktops/xfce/core/xfce4-power-manager.nix
+++ b/pkgs/desktops/xfce/core/xfce4-power-manager.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
     (if withGtk3
     then [ gtk3 libxfce4ui_gtk3 xfce4panel_gtk3 ]
     else [ gtk  libxfce4ui      xfce4-panel      ]);
+  propagatedUserEnvPkgs = [ xfconf ];
 
   postPatch = lib.optionalString withGtk3 ''
     substituteInPlace configure --replace gio-2.0 gio-unix-2.0
diff --git a/pkgs/desktops/xfce/core/xfce4-settings.nix b/pkgs/desktops/xfce/core/xfce4-settings.nix
index 592b03e8954a..a211bb8cc794 100644
--- a/pkgs/desktops/xfce/core/xfce4-settings.nix
+++ b/pkgs/desktops/xfce/core/xfce4-settings.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     xf86inputlibinput
     libxklavier
   ];
+  propagatedUserEnvPkgs = [ xfconf ];
 
   configureFlags = [ "--enable-pluggable-dialogs" "--enable-sound-settings" ];
 
