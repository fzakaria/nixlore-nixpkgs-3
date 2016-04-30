From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] display/desktop managers: change enable to enums
Date: Sat, 30 Apr 2016 04:28:44 +0000
Message-ID: <15096.patch.3bdf41a99e4d@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096/commits/3bdf41a99e4dc84ef8035192ae50468dc3329438
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/modularity.xml |  4 +-
 nixos/doc/manual/configuration/x-windows.xml  | 15 ++--
 nixos/lib/testing.nix                         | 10 ++-
 .../installation-cd-graphical-gnome.nix       |  5 +-
 .../installer/tools/nixos-generate-config.pl  |  3 +-
 nixos/modules/module-list.nix                 | 28 +++++++-
 nixos/modules/profiles/graphical.nix          |  4 +-
 nixos/modules/rename.nix                      | 50 +++++++++++--
 nixos/modules/services/hardware/bluetooth.nix |  4 +-
 .../services/x11/desktop-managers/default.nix | 38 +++-------
 .../x11/desktop-managers/enlightenment.nix    | 15 +---
 .../services/x11/desktop-managers/gnome3.nix  | 11 +--
 .../services/x11/desktop-managers/kde4.nix    | 12 +---
 .../services/x11/desktop-managers/kde5.nix    | 15 +---
 .../services/x11/desktop-managers/kodi.nix    | 14 +---
 .../services/x11/desktop-managers/xfce.nix    | 12 +---
 .../services/x11/desktop-managers/xterm.nix   | 13 +---
 .../services/x11/display-managers/auto.nix    | 14 +---
 .../services/x11/display-managers/default.nix | 30 +++++++-
 .../services/x11/display-managers/gdm.nix     | 13 +---
 .../services/x11/display-managers/kdm.nix     | 12 +---
 .../display-managers/lightdm-greeters/gtk.nix | 15 +---
 .../services/x11/display-managers/lightdm.nix | 16 ++---
 .../services/x11/display-managers/sddm.nix    | 19 ++---
 .../services/x11/display-managers/slim.nix    | 10 +--
 .../modules/services/x11/terminal-server.nix  |  2 +-
 .../x11/window-managers/afterstep.nix         |  9 +--
 .../services/x11/window-managers/awesome.nix  |  7 +-
 .../services/x11/window-managers/bspwm.nix    |  6 +-
 .../services/x11/window-managers/clfswm.nix   |  9 +--
 .../services/x11/window-managers/compiz.nix   |  7 +-
 .../services/x11/window-managers/default.nix  | 72 +++++++++----------
 .../services/x11/window-managers/dwm.nix      | 12 +---
 .../services/x11/window-managers/exwm.nix     |  6 +-
 .../services/x11/window-managers/fluxbox.nix  | 10 +--
 .../x11/window-managers/herbstluftwm.nix      |  9 +--
 .../services/x11/window-managers/i3.nix       |  7 +-
 .../services/x11/window-managers/icewm.nix    | 10 +--
 .../services/x11/window-managers/jwm.nix      | 10 +--
 .../services/x11/window-managers/metacity.nix |  9 +--
 .../services/x11/window-managers/notion.nix   |  9 +--
 .../services/x11/window-managers/openbox.nix  | 10 +--
 .../services/x11/window-managers/oroborus.nix | 10 +--
 .../services/x11/window-managers/qtile.nix    |  9 +--
 .../x11/window-managers/ratpoison.nix         | 10 +--
 .../services/x11/window-managers/sawfish.nix  | 10 +--
 .../services/x11/window-managers/spectrwm.nix |  9 +--
 .../services/x11/window-managers/stumpwm.nix  |  9 +--
 .../services/x11/window-managers/twm.nix      | 12 +---
 .../x11/window-managers/windowlab.nix         | 12 ++--
 .../x11/window-managers/windowmaker.nix       | 10 +--
 .../services/x11/window-managers/wmii.nix     |  8 +--
 .../services/x11/window-managers/xmonad.nix   |  7 +-
 nixos/release.nix                             |  9 ++-
 nixos/tests/common/x11.nix                    | 13 ++--
 nixos/tests/gnome3-gdm.nix                    |  4 +-
 nixos/tests/gnome3.nix                        |  6 +-
 nixos/tests/i3wm.nix                          |  6 +-
 nixos/tests/kde4.nix                          |  5 +-
 nixos/tests/lightdm.nix                       |  6 +-
 nixos/tests/phabricator.nix                   |  2 +-
 nixos/tests/sddm-kde5.nix                     | 15 ++--
 nixos/tests/sddm.nix                          | 13 ++--
 nixos/tests/trac.nix                          |  2 +-
 nixos/tests/xfce.nix                          |  9 ++-
 65 files changed, 315 insertions(+), 467 deletions(-)

diff --git a/nixos/doc/manual/configuration/modularity.xml b/nixos/doc/manual/configuration/modularity.xml
index d95091bd1628..e2ec100d2aa2 100644
--- a/nixos/doc/manual/configuration/modularity.xml
+++ b/nixos/doc/manual/configuration/modularity.xml
@@ -35,9 +35,7 @@ latter might look like this:
 <programlisting>
 { config, pkgs, ... }:
 
-{ services.xserver.enable = true;
-  services.xserver.displayManager.kdm.enable = true;
-  services.xserver.desktopManager.kde4.enable = true;
+{ services.xserver.desktopManager.enable = [ "kde4" ];
   environment.systemPackages = [ pkgs.kde4.kscreensaver ];
 }
 </programlisting>
diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
index 7f43acab2c38..3ada3732eeef 100644
--- a/nixos/doc/manual/configuration/x-windows.xml
+++ b/nixos/doc/manual/configuration/x-windows.xml
@@ -25,19 +25,20 @@ Otherwise, you can only log into a plain undecorated
 <command>xterm</command> window.  Thus you should pick one or more of
 the following lines:
 <programlisting>
-services.xserver.desktopManager.kde4.enable = true;
-services.xserver.desktopManager.xfce.enable = true;
-services.xserver.windowManager.xmonad.enable = true;
-services.xserver.windowManager.twm.enable = true;
-services.xserver.windowManager.icewm.enable = true;
+services.xserver.desktopManager.enable = [ "kde4" ];
+services.xserver.desktopManager.enable = [ "xfce" ];
+services.xserver.windowManager.enable = [ "xmonad" ];
+services.xserver.windowManager.enable = [ "twm" ];
+services.xserver.windowManager.enable = [ "icewm" ];
 </programlisting>
 </para>
 
 <para>NixOS’s default <emphasis>display manager</emphasis> (the
 program that provides a graphical login prompt and manages the X
-server) is SLiM.  You can select KDE’s <command>kdm</command> instead:
+server) depends on the selected desktop manager.  You can select 
+KDE’s <command>kdm</command> instead:
 <programlisting>
-services.xserver.displayManager.kdm.enable = true;
+services.xserver.displayManager.enable = "kdm";
 </programlisting>
 </para>
 
diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index f7159634e4f1..db3952413325 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -196,12 +196,10 @@ rec {
         {
           inherit require;
           virtualisation.memorySize = 1024;
-          services.xserver.enable = true;
-          services.xserver.displayManager.slim.enable = false;
-          services.xserver.displayManager.auto.enable = true;
-          services.xserver.windowManager.default = "icewm";
-          services.xserver.windowManager.icewm.enable = true;
-          services.xserver.desktopManager.default = "none";
+          services.xserver.displayManager.enable = "slim";
+          services.xserver.displayManager.slim.autoLogin = true;
+          services.xserver.displayManager.slim.defaultUser = "root";
+          services.xserver.windowManager.enable = [ "icewm" ];
         };
     in
       runInMachine ({
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
index 5725938465f5..df90991c6a27 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
@@ -9,15 +9,14 @@ with lib;
   imports = [ ./installation-cd-base.nix ];
 
   services.xserver = {
-    enable = true;
     # GDM doesn't start in virtual machines with ISO
+    displayManager.enable = "slim";
     displayManager.slim = {
-      enable = true;
       defaultUser = "root";
       autoLogin = true;
     };
+    desktopmanager.enable = [ "gnome3" ];
     desktopManager.gnome3 = {
-      enable = true;
       extraGSettingsOverrides = ''
         [org.gnome.desktop.background]
         show-desktop-icons=true
diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 8e75f8d3c40a..d25de73a6854 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -558,8 +558,7 @@ $bootLoaderConfig
   # services.xserver.xkbOptions = "eurosign:e";
 
   # Enable the KDE Desktop Environment.
-  # services.xserver.displayManager.kdm.enable = true;
-  # services.xserver.desktopManager.kde4.enable = true;
+  # services.xserver.desktopManager.enable = [ "kde4" ];
 
   # Define a user account. Don't forget to set a password with ‘passwd’.
   # users.extraUsers.guest = {
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b92361f628be..17217baf6ac2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -459,7 +459,15 @@
   ./services/x11/colord.nix
   ./services/x11/unclutter.nix
   ./services/x11/desktop-managers/default.nix
-  ./services/x11/display-managers/auto.nix
+  ./services/x11/desktop-managers/enlightenment.nix
+  ./services/x11/desktop-managers/gnome3.nix
+  ./services/x11/desktop-managers/kde4.nix
+  ./services/x11/desktop-managers/kde5.nix
+  ./services/x11/desktop-managers/kodi.nix
+  ./services/x11/desktop-managers/none.nix
+  ./services/x11/desktop-managers/xfce.nix
+  ./services/x11/desktop-managers/xterm.nix
+  #./services/x11/display-managers/auto.nix
   ./services/x11/display-managers/default.nix
   ./services/x11/display-managers/gdm.nix
   ./services/x11/display-managers/kdm.nix
@@ -471,16 +479,32 @@
   ./services/x11/hardware/synaptics.nix
   ./services/x11/hardware/wacom.nix
   ./services/x11/redshift.nix
+  ./services/x11/window-managers/afterstep.nix
   ./services/x11/window-managers/awesome.nix
+  ./services/x11/window-managers/bspwm.nix
+  ./services/x11/window-managers/clfswm.nix
   #./services/x11/window-managers/compiz.nix
   ./services/x11/window-managers/default.nix
+  ./services/x11/window-managers/dwm.nix
+  ./services/x11/window-managers/exwm.nix
   ./services/x11/window-managers/fluxbox.nix
+  ./services/x11/window-managers/herbstluftwm.nix
+  ./services/x11/window-managers/i3.nix
   ./services/x11/window-managers/icewm.nix
-  ./services/x11/window-managers/bspwm.nix
+  ./services/x11/window-managers/jwm.nix
   ./services/x11/window-managers/metacity.nix
   ./services/x11/window-managers/none.nix
+  ./services/x11/window-managers/notion.nix
+  ./services/x11/window-managers/openbox.nix
+  ./services/x11/window-managers/oroborus.nix
+  ./services/x11/window-managers/qtile.nix
+  ./services/x11/window-managers/ratpoison.nix
+  ./services/x11/window-managers/sawfish.nix
+  ./services/x11/window-managers/spectrwm.nix
+  ./services/x11/window-managers/stumpwm.nix
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
+  ./services/x11/window-managers/windowmaker.nix
   ./services/x11/window-managers/wmii.nix
   ./services/x11/window-managers/xmonad.nix
   ./services/x11/xfs.nix
diff --git a/nixos/modules/profiles/graphical.nix b/nixos/modules/profiles/graphical.nix
index 8ee1628f876c..ff11d094ae25 100644
--- a/nixos/modules/profiles/graphical.nix
+++ b/nixos/modules/profiles/graphical.nix
@@ -5,9 +5,7 @@
 
 {
   services.xserver = {
-    enable = true;
-    displayManager.kdm.enable = true;
-    desktopManager.kde4.enable = true;
+    desktopManager.enable = [ "kde4" ];
     synaptics.enable = true; # for touchpad support on many laptops
   };
 
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 6b02446d53b4..d980e9dc735d 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -93,18 +93,11 @@ with lib;
 
     (mkAliasOptionModule [ "environment" "checkConfigurationOptions" ] [ "_module" "check" ])
 
-    # XBMC
-    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "xbmc" ] [ "services" "xserver" "desktopManager" "kodi" ])
-    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "xbmc" ] [ "services" "xserver" "desktopManager" "kodi" ])
-
     # DNSCrypt-proxy
     (mkRenamedOptionModule [ "services" "dnscrypt-proxy" "port" ] [ "services" "dnscrypt-proxy" "localPort" ])
 
     (mkRenamedOptionModule [ "services" "hostapd" "extraCfg" ] [ "services" "hostapd" "extraConfig" ])
 
-    # Enlightenment
-    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "e19" "enable" ] [ "services" "xserver" "desktopManager" "enlightenment" "enable" ])
-
     # Iodine
     (mkRenamedOptionModule [ "services" "iodined" "enable" ] [ "services" "iodine" "server" "enable" ])
     (mkRenamedOptionModule [ "services" "iodined" "domain" ] [ "services" "iodine" "server" "domain" ])
@@ -124,5 +117,48 @@ with lib;
     (mkRemovedOptionModule [ "services" "printing" "cupsdConf" ])
     (mkRemovedOptionModule [ "services" "xserver" "startGnuPGAgent" ])
 
+    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "e19" "enable" ] [ "services" "xserver" "desktopManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "enlightenment" "enable" ] [ "services" "xserver" "desktopManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "gnome3" "enable" ] [ "services" "xserver" "desktopManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "kde4" "enable" ] [ "services" "xserver" "desktopManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "kde5" "enable" ] [ "services" "xserver" "desktopManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "kodi" "enable" ] [ "services" "xserver" "desktopManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "xfce" "enable" ] [ "services" "xserver" "desktopManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "xterm" "enable" ] [ "services" "xserver" "desktopManager" "enable" ])
+
+    (mkRemovedOptionModule [ "services" "xserver" "displayManager" "auto" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "gdm" "enable" ] [ "services" "xserver" "displayManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "kdm" "enable" ] [ "services" "xserver" "displayManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "lighdm" "enable" ] [ "services" "xserver" "displayManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "sddm" "enable" ] [ "services" "xserver" "displayManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "displayManager" "slim" "enable" ] [ "services" "xserver" "displayManager" "enable" ])
+
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "afterstep" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "awesome" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "bspw" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "clfswm" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "compiz" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "dwm" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "exwm" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "fluxbox" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "herbstluftwm" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "i3" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "icewm" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "jwm" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "metacity" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "notion" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "openbox" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "oroborus" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "qtile" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "ratpoison" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "sawfish" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "spectrwm" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "stumpwm" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "twm" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "windowlab" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "windowmaker" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "wmii" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+    (mkRenamedOptionModule [ "services" "xserver" "windowManager" "xmonad" "enable" ] [ "services" "xserver" "windowManager" "enable" ])
+
   ];
 }
diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index fc95c4910bf7..de6898dcbfad 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -2,7 +2,7 @@
 
 with lib;
 let
-    bluez-bluetooth = if config.services.xserver.desktopManager.kde4.enable then pkgs.bluez else pkgs.bluez5;
+    bluez-bluetooth = if (elem "kde4" config.services.xserver.desktopManager.enable) then pkgs.bluez else pkgs.bluez5;
 
     configBluez = {
         description = "Bluetooth Service";
@@ -36,7 +36,7 @@ let
         };
     };
 
-    bluezConfig = if config.services.xserver.desktopManager.kde4.enable then configBluez else configBluez5;
+    bluezConfig = if (elem "kde4" config.services.xserver.desktopManager.enable) then configBluez else configBluez5;
 in
 
 {
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 1ea7b5ccf16a..402580f92b09 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -11,21 +11,22 @@ let
   # the xserver is enabled, the `feh' program is used as a fallback.
   needBGCond = d: ! (d ? bgSupport && d.bgSupport) && xcfg.enable;
 
+  dms = [ "enlightenment" "gnome3" "kde4" "kde5" "kodi" "xfce" "xterm" ];
+
 in
 
 {
-  # Note: the order in which desktop manager modules are imported here
-  # determines the default: later modules (if enabled) are preferred.
-  # E.g., if KDE is enabled, it supersedes xterm.
-  imports = [
-    ./none.nix ./xterm.nix ./xfce.nix ./kde4.nix ./kde5.nix
-    ./enlightenment.nix ./gnome3.nix ./kodi.nix
-  ];
-
   options = {
 
     services.xserver.desktopManager = {
 
+      enable = mkOption {
+        type    = with types; listOf (enum dms);
+        default = [];
+        example = [ (lib.head dms) ];
+        description = "Enabled desktop manager";
+      };
+
       session = mkOption {
         internal = true;
         default = [];
@@ -53,32 +54,13 @@ in
         };
       };
 
-      default = mkOption {
-        type = types.str;
-        default = "";
-        example = "none";
-        description = "Default desktop manager loaded if none have been chosen.";
-        apply = defaultDM:
-          if defaultDM == "" && cfg.session.list != [] then
-            (head cfg.session.list).name
-          else if any (w: w.name == defaultDM) cfg.session.list then
-            defaultDM
-          else
-            throw ''
-              Default desktop manager (${defaultDM}) not found.
-              Probably you want to change
-                services.xserver.desktopManager.default = "${defaultDM}";
-              to one of
-                ${concatMapStringsSep "\n  " (w: "services.xserver.desktopManager.default = \"${w.name}\";") cfg.session.list}
-            '';
-      };
-
     };
 
   };
 
   config = {
     services.xserver.displayManager.session = cfg.session.list;
+    services.xserver.enable = mkIf (cfg.enable != []) true;
     environment.systemPackages =
       mkIf cfg.session.needBGPackages [ pkgs.feh ];
   };
diff --git a/nixos/modules/services/x11/desktop-managers/enlightenment.nix b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
index 11df7297833b..259a942ff8f2 100644
--- a/nixos/modules/services/x11/desktop-managers/enlightenment.nix
+++ b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
@@ -5,8 +5,7 @@ with lib;
 let
 
   e = pkgs.enlightenment;
-  xcfg = config.services.xserver;
-  cfg = xcfg.desktopManager.enlightenment;
+  dmcfg = config.services.xserver.desktopManager;
   GST_PLUGIN_PATH = lib.makeSearchPathOutputs "lib/gstreamer-1.0" ["lib"] [
     pkgs.gst_all_1.gst-plugins-base
     pkgs.gst_all_1.gst-plugins-good
@@ -16,17 +15,7 @@ let
 in
 
 {
-  options = {
-
-    services.xserver.desktopManager.enlightenment.enable = mkOption {
-      default = false;
-      example = true;
-      description = "Enable the Enlightenment desktop environment.";
-    };
-
-  };
-
-  config = mkIf (xcfg.enable && cfg.enable) {
+  config = mkIf (elem "enlightenment" dmcfg.enable) {
 
     environment.systemPackages = [
       e.efl e.evas e.emotion e.elementary e.enlightenment
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index b112fc2422a7..c34371050b81 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -3,7 +3,8 @@
 with lib;
 
 let
-  cfg = config.services.xserver.desktopManager.gnome3;
+  dmcfg = config.services.xserver.desktopManager;
+  cfg = dmcfg.gnome3;
   gnome3 = config.environment.gnome3.packageSet;
 
   # Remove packages of ys from xs, based on their names
@@ -53,12 +54,6 @@ in {
   options = {
 
     services.xserver.desktopManager.gnome3 = {
-      enable = mkOption {
-        default = false;
-        example = true;
-        description = "Enable Gnome 3 desktop manager.";
-      };
-
       sessionPath = mkOption {
         default = [];
         example = literalExample "[ pkgs.gnome3.gpaste ]";
@@ -97,7 +92,7 @@ in {
 
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "gnome3" dmcfg.enable) {
 
     # Enable helpful DBus services.
     security.polkit.enable = true;
diff --git a/nixos/modules/services/x11/desktop-managers/kde4.nix b/nixos/modules/services/x11/desktop-managers/kde4.nix
index 80e408be4923..e4db644be356 100644
--- a/nixos/modules/services/x11/desktop-managers/kde4.nix
+++ b/nixos/modules/services/x11/desktop-managers/kde4.nix
@@ -4,8 +4,8 @@ with lib;
 
 let
 
-  xcfg = config.services.xserver;
-  cfg = xcfg.desktopManager.kde4;
+  dmcfg = config.services.xserver.desktopManager;
+  cfg = dmcfg.kde4;
   xorg = pkgs.xorg;
   kde_workspace = config.services.xserver.desktopManager.kde4.kdeWorkspacePackage;
 
@@ -50,12 +50,6 @@ in
   options = {
 
     services.xserver.desktopManager.kde4 = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable the KDE 4 desktop environment.";
-      };
-
       phononBackends = mkOption {
         type = types.listOf types.str;
         default = ["gstreamer"];
@@ -74,7 +68,7 @@ in
   };
 
 
-  config = mkIf (xcfg.enable && cfg.enable) {
+  config = mkIf (elem "kde4" dmcfg.enable) {
 
     # If KDE 4 is enabled, make it the default desktop manager (unless
     # overridden by the user's configuration).
diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
index 70dc1ac2a26a..c8e24bb4b767 100644
--- a/nixos/modules/services/x11/desktop-managers/kde5.nix
+++ b/nixos/modules/services/x11/desktop-managers/kde5.nix
@@ -4,8 +4,8 @@ with lib;
 
 let
 
-  xcfg = config.services.xserver;
-  cfg = xcfg.desktopManager.kde5;
+  dmcfg = config.services.xserver.desktopManager;
+  cfg = dmcfg.kde5;
   xorg = pkgs.xorg;
 
   kde5 = pkgs.kde5;
@@ -16,12 +16,6 @@ in
   options = {
 
     services.xserver.desktopManager.kde5 = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable the Plasma 5 (KDE 5) desktop environment.";
-      };
-
       phonon = {
 
         gstreamer = {
@@ -47,10 +41,7 @@ in
   };
 
 
-  config = mkIf (xcfg.enable && cfg.enable) {
-
-    warnings = optional config.services.xserver.desktopManager.kde4.enable
-      "KDE 4 should not be enabled at the same time as KDE 5";
+  config = mkIf (elem "kde5" dmcfg.enable) {
 
     services.xserver.desktopManager.session = singleton {
       name = "kde5";
diff --git a/nixos/modules/services/x11/desktop-managers/kodi.nix b/nixos/modules/services/x11/desktop-managers/kodi.nix
index de00ff93b17c..3b79d29ef2ff 100644
--- a/nixos/modules/services/x11/desktop-managers/kodi.nix
+++ b/nixos/modules/services/x11/desktop-managers/kodi.nix
@@ -3,21 +3,11 @@
 with lib;
 
 let
-  cfg = config.services.xserver.desktopManager.kodi;
+  dmcfg = config.services.xserver.desktopManager;
 in
 
 {
-  options = {
-    services.xserver.desktopManager.kodi = {
-      enable = mkOption {
-        default = false;
-        example = true;
-        description = "Enable the kodi multimedia center.";
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "kodi" dmcfg.enable) {
     services.xserver.desktopManager.session = [{
       name = "kodi";
       start = ''
diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 33b6dd32c193..5c0f9895d74c 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -4,20 +4,14 @@ with lib;
 
 let
 
-  xcfg = config.services.xserver;
-  cfg = xcfg.desktopManager.xfce;
+  dmcfg = config.services.xserver.desktopManager;
+  cfg = dmcfg.xfce;
 
 in
 
 {
   options = {
 
-    services.xserver.desktopManager.xfce.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Enable the Xfce desktop environment.";
-    };
-
     services.xserver.desktopManager.xfce.thunarPlugins = mkOption {
       default = [];
       type = types.listOf types.package;
@@ -29,7 +23,7 @@ in
   };
 
 
-  config = mkIf (xcfg.enable && cfg.enable) {
+  config = mkIf (elem "xfce" dmcfg.enable) {
 
     services.xserver.desktopManager.session = singleton
       { name = "xfce";
diff --git a/nixos/modules/services/x11/desktop-managers/xterm.nix b/nixos/modules/services/x11/desktop-managers/xterm.nix
index eab914071410..9a63cb32d81c 100644
--- a/nixos/modules/services/x11/desktop-managers/xterm.nix
+++ b/nixos/modules/services/x11/desktop-managers/xterm.nix
@@ -4,22 +4,13 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.desktopManager.xterm;
+  dmcfg = config.services.xserver.desktopManager;
 
 in
 
 {
-  options = {
 
-    services.xserver.desktopManager.xterm.enable = mkOption {
-      default = true;
-      example = false;
-      description = "Enable a xterm terminal as a desktop manager.";
-    };
-
-  };
-
-  config = mkIf (config.services.xserver.enable && cfg.enable) {
+  config = mkIf (elem "xterm" dmcfg.enable) {
 
     services.xserver.desktopManager.session = singleton
       { name = "xterm";
diff --git a/nixos/modules/services/x11/display-managers/auto.nix b/nixos/modules/services/x11/display-managers/auto.nix
index c02ccdf12b65..8a6cd89991c9 100644
--- a/nixos/modules/services/x11/display-managers/auto.nix
+++ b/nixos/modules/services/x11/display-managers/auto.nix
@@ -17,16 +17,6 @@ in
 
     services.xserver.displayManager.auto = {
 
-      enable = mkOption {
-        default = false;
-        description = ''
-          Whether to enable the fake "auto" display manager, which
-          automatically logs in the user specified in the
-          <option>user</option> option.  This is mostly useful for
-          automated tests.
-        '';
-      };
-
       user = mkOption {
         default = "root";
         description = "The user account to login automatically.";
@@ -39,10 +29,10 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (dmcfg.enable == "auto") {
 
+    services.xserver.displayManager.enable = "slim";
     services.xserver.displayManager.slim = {
-      enable = true;
       autoLogin = true;
       defaultUser = cfg.user;
     };
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index be634fc259a2..51dead9b6387 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -27,6 +27,22 @@ let
     Xft.hintstyle: hint${fontconfig.hinting.style}
   '';
 
+  # select a default display manager according to the desktop manager
+  selectDM = dms:
+    let default = "lightdm"; 
+        selected = head dms;
+    in
+    if dms == [] then default
+    else if elem selected [ "kde4" "kde5" ] then "kdm"
+    else default;
+
+  defaultWM =
+    if cfg.windowManager.enable == [] then "none"
+    else head cfg.windowManager.enable;
+  defaultDM =
+    if cfg.desktopManager.enable == [] then "none"
+    else head cfg.desktopManager.enable;
+
   # file provided by services.xserver.displayManager.session.script
   xsession = wm: dm: pkgs.writeScript "xsession"
     ''
@@ -102,9 +118,9 @@ let
       # The session type is "<desktop-manager> + <window-manager>", so
       # extract those.
       windowManager="''${sessionType##* + }"
-      : ''${windowManager:=${cfg.windowManager.default}}
+      : ''${windowManager:=${defaultWM}}
       desktopManager="''${sessionType% + *}"
-      : ''${desktopManager:=${cfg.desktopManager.default}}
+      : ''${desktopManager:=${defaultDM}}
 
       # Start the window manager.
       case $windowManager in
@@ -151,6 +167,8 @@ let
       '') names}
     '';
 
+  dms = [ "gdm" "kdm" "lightdm" "sddm" "slim" ];
+
 in
 
 {
@@ -159,6 +177,13 @@ in
 
     services.xserver.displayManager = {
 
+      enable = mkOption {
+        type    = types.nullOr (types.enum dms);
+        default = null;
+        example = lib.head dms;
+        description = "Enabled display manager";
+      };
+
       xauthBin = mkOption {
         internal = true;
         default = "${xorg.xauth}/bin/xauth";
@@ -276,6 +301,7 @@ in
 
   config = {
     services.xserver.displayManager.xserverBin = "${xorg.xorgserver.out}/bin/X";
+    services.xserver.displayManager.enable = mkIf config.services.xserver.enable (mkDefault (selectDM config.services.xserver.desktopManager.enable));
   };
 
   imports = [
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 52847d2f8d2c..7c0936c5f32b 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.displayManager;
+  dmcfg = config.services.xserver.displayManager;
   gnome3 = config.environment.gnome3.packageSet;
   gdm = gnome3.gdm;
 
@@ -18,13 +18,6 @@ in
 
     services.xserver.displayManager.gdm = {
 
-      enable = mkEnableOption ''
-        GDM as the display manager.
-        <emphasis>GDM in NixOS is not well-tested with desktops other
-        than GNOME, so use with caution, as it could render the
-        system unusable.</emphasis>
-      '';
-
       debug = mkEnableOption ''
         debugging messages in GDM
       '';
@@ -72,7 +65,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.gdm.enable {
+  config = mkIf (dmcfg.enable == "gdm") {
 
     assertions = [
       { assertion = cfg.gdm.autoLogin.enable -> cfg.gdm.autoLogin.user != null;
@@ -80,8 +73,6 @@ in
       }
     ];
 
-    services.xserver.displayManager.slim.enable = false;
-
     users.extraUsers.gdm =
       { name = "gdm";
         uid = config.ids.uids.gdm;
diff --git a/nixos/modules/services/x11/display-managers/kdm.nix b/nixos/modules/services/x11/display-managers/kdm.nix
index 9b937ff7ee18..6fe68a9dba23 100644
--- a/nixos/modules/services/x11/display-managers/kdm.nix
+++ b/nixos/modules/services/x11/display-managers/kdm.nix
@@ -78,14 +78,6 @@ in
 
     services.xserver.displayManager.kdm = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the KDE display manager.
-        '';
-      };
-
       enableXDMCP = mkOption {
         type = types.bool;
         default = false;
@@ -129,9 +121,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-
-    services.xserver.displayManager.slim.enable = false;
+  config = mkIf (dmcfg.enable == "kdm") {
 
     services.xserver.displayManager.job =
       { execCmd =
diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index 543dd628ce66..6aab77b0c7b1 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -4,8 +4,7 @@ with lib;
 
 let
 
-  dmcfg = config.services.xserver.displayManager;
-  ldmcfg = dmcfg.lightdm;
+  ldmcfg = config.services.xserver.displayManager.lightdm;
   cfg = ldmcfg.greeters.gtk;
 
   inherit (pkgs) stdenv lightdm writeScript writeText;
@@ -56,14 +55,6 @@ in
 
     services.xserver.displayManager.lightdm.greeters.gtk = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether to enable lightdm-gtk-greeter as the lightdm greeter.
-        '';
-      };
-
       theme = {
 
         package = mkOption {
@@ -110,9 +101,9 @@ in
 
   };
 
-  config = mkIf (ldmcfg.enable && cfg.enable) {
+  config = mkIf (ldmcfg.enable == "gtk") {
 
-    services.xserver.displayManager.lightdm.greeter = mkDefault {
+    services.xserver.displayManager.lightdm.greeter =  {
       package = wrappedGtkGreeter;
       name = "lightdm-gtk-greeter";
     };
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index ac7db3d9adc4..6c37f9ef03f0 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -46,11 +46,9 @@ let
       greeter-session = ${cfg.greeter.name}
       ${cfg.extraSeatDefaults}
     '';
+  gts = [ "gtk" ];
 in
 {
-  # Note: the order in which lightdm greeter modules are imported
-  # here determines the default: later modules (if enable) are
-  # preferred.
   imports = [
     ./lightdm-greeters/gtk.nix
   ];
@@ -60,11 +58,10 @@ in
     services.xserver.displayManager.lightdm = {
 
       enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable lightdm as the display manager.
-        '';
+        type    = with types; nullOr (enum gts);
+        default = "gtk";
+        example = lib.head gts;
+        description = "Enabled greeter";
       };
 
       greeter =  {
@@ -105,8 +102,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    services.xserver.displayManager.slim.enable = false;
+  config = mkIf (dmcfg.enable == "lightdm") {
 
     services.xserver.displayManager.job = {
       logsXsession = true;
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 7a17a222bcab..dcb2b6f81b9c 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -67,8 +67,12 @@ let
 
   defaultSessionName =
     let
-      dm = xcfg.desktopManager.default;
-      wm = xcfg.windowManager.default;
+      dms = xcfg.desktopManager.enable;
+      dm = if dms == [] then "none"
+           else head dms;
+      wms = xcfg.windowManager.enable;
+      wm = if wms == [] then "none"
+           else head wms;
     in dm + optionalString (wm != "none") (" + " + wm);
 
 in
@@ -76,13 +80,6 @@ in
   options = {
 
     services.xserver.displayManager.sddm = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable sddm as the display manager.
-        '';
-      };
 
       extraConfig = mkOption {
         type = types.str;
@@ -182,7 +179,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (dmcfg.enable == "sddm") {
 
     assertions = [
       { assertion = cfg.autoLogin.enable -> cfg.autoLogin.user != null;
@@ -199,8 +196,6 @@ in
       }
     ];
 
-    services.xserver.displayManager.slim.enable = false;
-
     services.xserver.displayManager.job = {
       logsXsession = true;
 
diff --git a/nixos/modules/services/x11/display-managers/slim.nix b/nixos/modules/services/x11/display-managers/slim.nix
index ce44c9f54a31..0a20a788c9ea 100644
--- a/nixos/modules/services/x11/display-managers/slim.nix
+++ b/nixos/modules/services/x11/display-managers/slim.nix
@@ -47,14 +47,6 @@ in
 
     services.xserver.displayManager.slim = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = config.services.xserver.enable;
-        description = ''
-          Whether to enable SLiM as the display manager.
-        '';
-      };
-
       theme = mkOption {
         type = types.nullOr types.path;
         default = pkgs.fetchurl {
@@ -114,7 +106,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (dmcfg.enable == "slim") {
 
     services.xserver.displayManager.job =
       { preStart =
diff --git a/nixos/modules/services/x11/terminal-server.nix b/nixos/modules/services/x11/terminal-server.nix
index 09d0ab077515..f402a5f155a4 100644
--- a/nixos/modules/services/x11/terminal-server.nix
+++ b/nixos/modules/services/x11/terminal-server.nix
@@ -17,7 +17,7 @@ with lib;
     services.xserver.videoDrivers = [];
 
     # Enable KDM.  Any display manager will do as long as it supports XDMCP.
-    services.xserver.displayManager.kdm.enable = true;
+    services.xserver.displayManager.enable = "kdm";
     services.xserver.displayManager.kdm.enableXDMCP = true;
     services.xserver.displayManager.kdm.extraConfig =
       ''
diff --git a/nixos/modules/services/x11/window-managers/afterstep.nix b/nixos/modules/services/x11/window-managers/afterstep.nix
index ba88a64c702a..2bf27e8aa953 100644
--- a/nixos/modules/services/x11/window-managers/afterstep.nix
+++ b/nixos/modules/services/x11/window-managers/afterstep.nix
@@ -3,16 +3,11 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.afterstep;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
-  ###### interface
-  options = {
-    services.xserver.windowManager.afterstep.enable = mkEnableOption "afterstep";
-  };
-
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "afterstep" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "afterstep";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/awesome.nix b/nixos/modules/services/x11/window-managers/awesome.nix
index 455b3568499f..f17789417953 100644
--- a/nixos/modules/services/x11/window-managers/awesome.nix
+++ b/nixos/modules/services/x11/window-managers/awesome.nix
@@ -4,7 +4,8 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.windowManager.awesome;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = emcfg.awesome;
   awesome = cfg.package;
 
 in
@@ -17,8 +18,6 @@ in
 
     services.xserver.windowManager.awesome = {
 
-      enable = mkEnableOption "Awesome window manager";
-
       luaModules = mkOption {
         default = [];
         type = types.listOf types.package;
@@ -40,7 +39,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "awesome" wmcfg.enable) {
 
     services.xserver.windowManager.session = singleton
       { name = "awesome";
diff --git a/nixos/modules/services/x11/window-managers/bspwm.nix b/nixos/modules/services/x11/window-managers/bspwm.nix
index 271b1b6cf5da..b06189c746d4 100644
--- a/nixos/modules/services/x11/window-managers/bspwm.nix
+++ b/nixos/modules/services/x11/window-managers/bspwm.nix
@@ -3,13 +3,13 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.bspwm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.bspwm;
 in
 
 {
   options = {
     services.xserver.windowManager.bspwm = {
-        enable = mkEnableOption "bspwm";
         startThroughSession = mkOption {
             type = with types; bool;
             default = false;
@@ -32,7 +32,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "bspwm" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "bspwm";
       start = if cfg.startThroughSession
diff --git a/nixos/modules/services/x11/window-managers/clfswm.nix b/nixos/modules/services/x11/window-managers/clfswm.nix
index 176c1f461271..f089fdf7da9c 100644
--- a/nixos/modules/services/x11/window-managers/clfswm.nix
+++ b/nixos/modules/services/x11/window-managers/clfswm.nix
@@ -3,15 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.clfswm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.clfswm;
 in
 
 {
-  options = {
-    services.xserver.windowManager.clfswm.enable = mkEnableOption "clfswm";
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "clfswm" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "clfswm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/compiz.nix b/nixos/modules/services/x11/window-managers/compiz.nix
index 539a83f99068..eb2967ddc685 100644
--- a/nixos/modules/services/x11/window-managers/compiz.nix
+++ b/nixos/modules/services/x11/window-managers/compiz.nix
@@ -4,7 +4,8 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.windowManager.compiz;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.compiz;
   xorg = config.services.xserver.package;
 
 in
@@ -15,8 +16,6 @@ in
 
     services.xserver.windowManager.compiz = {
 
-      enable = mkEnableOption "compiz";
-
       renderingFlag = mkOption {
         default = "";
         example = "--indirect-rendering";
@@ -28,7 +27,7 @@ in
   };
 
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "compiz" wmcfg.enable) {
 
     services.xserver.windowManager.session = singleton
       { name = "compiz";
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index fce71bbda7e2..0736feaf60e1 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -4,37 +4,48 @@ with lib;
 
 let
   cfg = config.services.xserver.windowManager;
+  wms = [
+    "afterstep"
+    "awesome"
+    "bspwm"
+    "clfswm"
+    "compiz"
+    "dwm"
+    "exwm"
+    "fluxbox"
+    "herbstluftwm"
+    "i3"
+    "icewm"
+    "jwm"
+    "metacity"
+    "notion"
+    "openbox"
+    "oroborus"
+    "qtile"
+    "ratpoison"
+    "sawfish"
+    "spectrwm"
+    "stumpwm"
+    "twm"
+    "windowlab"
+    "windowmaker"
+    "wmii"
+    "xmonad" ];
+
 in
 
 {
-  imports = [
-    ./afterstep.nix
-    ./bspwm.nix
-    ./compiz.nix
-    ./dwm.nix
-    ./exwm.nix
-    ./fluxbox.nix
-    ./herbstluftwm.nix
-    ./i3.nix
-    ./jwm.nix
-    ./metacity.nix
-    ./openbox.nix
-    ./notion.nix
-    ./ratpoison.nix
-    ./sawfish.nix
-    ./stumpwm.nix
-    ./spectrwm.nix
-    ./twm.nix
-    ./windowmaker.nix
-    ./wmii.nix
-    ./xmonad.nix
-    ./qtile.nix
-    ./none.nix ];
-
   options = {
 
     services.xserver.windowManager = {
 
+      enable = mkOption {
+        type    = with types; listOf (enum wms);
+        default = [];
+        example = [ lib.head wms ];
+        description = "Enabled window manager";
+      };
+
       session = mkOption {
         internal = true;
         default = [];
@@ -52,23 +63,12 @@ in
         });
       };
 
-      default = mkOption {
-        type = types.str;
-        default = "none";
-        example = "wmii";
-        description = "Default window manager loaded if none have been chosen.";
-        apply = defaultWM:
-          if any (w: w.name == defaultWM) cfg.session then
-            defaultWM
-          else
-            throw "Default window manager (${defaultWM}) not found.";
-      };
-
     };
 
   };
 
   config = {
     services.xserver.displayManager.session = cfg.session;
+    services.xserver.enable = mkIf (cfg.enable != []) true;
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/dwm.nix b/nixos/modules/services/x11/window-managers/dwm.nix
index a74bfce097de..73cbc20fadcc 100644
--- a/nixos/modules/services/x11/window-managers/dwm.nix
+++ b/nixos/modules/services/x11/window-managers/dwm.nix
@@ -4,22 +4,16 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.windowManager.dwm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.dwm;
 
 in
 
 {
 
-  ###### interface
-
-  options = {
-    services.xserver.windowManager.dwm.enable = mkEnableOption "dwm";
-  };
-
-
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "dwm" wmcfg.enable) {
 
     services.xserver.windowManager.session = singleton
       { name = "dwm";
diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
index dbbd8a125d66..fead44367cc4 100644
--- a/nixos/modules/services/x11/window-managers/exwm.nix
+++ b/nixos/modules/services/x11/window-managers/exwm.nix
@@ -3,7 +3,8 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.exwm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.exwm;
   loadScript = pkgs.writeText "emacs-exwm-load" ''
     (require 'exwm)
     ${optionalString cfg.enableDefaultConfig ''
@@ -18,7 +19,6 @@ in
 {
   options = {
     services.xserver.windowManager.exwm = {
-      enable = mkEnableOption "exwm";
       enableDefaultConfig = mkOption {
         default = true;
         example = false;
@@ -43,7 +43,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "exwm" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "exwm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/fluxbox.nix b/nixos/modules/services/x11/window-managers/fluxbox.nix
index b409335702af..e350fa6e3fe2 100644
--- a/nixos/modules/services/x11/window-managers/fluxbox.nix
+++ b/nixos/modules/services/x11/window-managers/fluxbox.nix
@@ -3,16 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.fluxbox;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.fluxbox;
 in
 {
-  ###### interface
-  options = {
-    services.xserver.windowManager.fluxbox.enable = mkEnableOption "fluxbox";
-  };
-
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "fluxbox" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "fluxbox";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
index 829935fa432b..92ab11046d64 100644
--- a/nixos/modules/services/x11/window-managers/herbstluftwm.nix
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -3,15 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.herbstluftwm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.herbstluftwm;
 in
 
 {
-  options = {
-    services.xserver.windowManager.herbstluftwm.enable = mkEnableOption "herbstluftwm";
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "herbstluftwm" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "herbstluftwm";
       start = "
diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
index 2e2e10cc33b0..633f44f9f197 100644
--- a/nixos/modules/services/x11/window-managers/i3.nix
+++ b/nixos/modules/services/x11/window-managers/i3.nix
@@ -3,14 +3,13 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.i3;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.i3;
 in
 
 {
   options = {
     services.xserver.windowManager.i3 = {
-      enable = mkEnableOption "i3";
-
       configFile = mkOption {
         default = null;
         type = types.nullOr types.path;
@@ -22,7 +21,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "i3" wmcfg.enable) {
     services.xserver.windowManager = {
       session = [{
         name = "i3";
diff --git a/nixos/modules/services/x11/window-managers/icewm.nix b/nixos/modules/services/x11/window-managers/icewm.nix
index f4ae9222df67..dd748aca191f 100644
--- a/nixos/modules/services/x11/window-managers/icewm.nix
+++ b/nixos/modules/services/x11/window-managers/icewm.nix
@@ -3,16 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.icewm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.icewm;
 in
 {
-  ###### interface
-  options = {
-    services.xserver.windowManager.icewm.enable = mkEnableOption "icewm";
-  };
-
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "icewm" wmcfg.enable) {
     services.xserver.windowManager.session = singleton
       { name = "icewm";
         start =
diff --git a/nixos/modules/services/x11/window-managers/jwm.nix b/nixos/modules/services/x11/window-managers/jwm.nix
index 0e8dab2e9224..eadd48236102 100644
--- a/nixos/modules/services/x11/window-managers/jwm.nix
+++ b/nixos/modules/services/x11/window-managers/jwm.nix
@@ -3,16 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.jwm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.jwm;
 in
 {
-  ###### interface
-  options = {
-    services.xserver.windowManager.jwm.enable = mkEnableOption "jwm";
-  };
-
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "jwm" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "jwm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/metacity.nix b/nixos/modules/services/x11/window-managers/metacity.nix
index 2957ad91be45..45caae8ba1b2 100644
--- a/nixos/modules/services/x11/window-managers/metacity.nix
+++ b/nixos/modules/services/x11/window-managers/metacity.nix
@@ -4,18 +4,15 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.windowManager.metacity;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.metacity;
   xorg = config.services.xserver.package;
   gnome = pkgs.gnome;
 
 in
 
 {
-  options = {
-    services.xserver.windowManager.metacity.enable = mkEnableOption "metacity";
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "metacity" wmcfg.enable) {
 
     services.xserver.windowManager.session = singleton
       { name = "metacity";
diff --git a/nixos/modules/services/x11/window-managers/notion.nix b/nixos/modules/services/x11/window-managers/notion.nix
index 4ece0d241c90..e233a1f7c821 100644
--- a/nixos/modules/services/x11/window-managers/notion.nix
+++ b/nixos/modules/services/x11/window-managers/notion.nix
@@ -3,15 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.notion;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.notion;
 in
 
 {
-  options = {
-    services.xserver.windowManager.notion.enable = mkEnableOption "notion";
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "notion" wmcfg.enable) {
     services.xserver.windowManager = {
       session = [{
         name = "notion";
diff --git a/nixos/modules/services/x11/window-managers/openbox.nix b/nixos/modules/services/x11/window-managers/openbox.nix
index 07ef77151e95..0abe4af70fb3 100644
--- a/nixos/modules/services/x11/window-managers/openbox.nix
+++ b/nixos/modules/services/x11/window-managers/openbox.nix
@@ -2,16 +2,12 @@
 
 with lib;
 let
-  inherit (lib) mkOption mkIf;
-  cfg = config.services.xserver.windowManager.openbox;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.openbox;
 in
 
 {
-  options = {
-    services.xserver.windowManager.openbox.enable = mkEnableOption "openbox";
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "openbox" wmcfg.enable) {
     services.xserver.windowManager = {
       session = [{
         name = "openbox";
diff --git a/nixos/modules/services/x11/window-managers/oroborus.nix b/nixos/modules/services/x11/window-managers/oroborus.nix
index bd7e3396864b..e485abbf9863 100644
--- a/nixos/modules/services/x11/window-managers/oroborus.nix
+++ b/nixos/modules/services/x11/window-managers/oroborus.nix
@@ -3,16 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.oroborus;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.oroborus;
 in
 {
-  ###### interface
-  options = {
-    services.xserver.windowManager.oroborus.enable = mkEnableOption "oroborus";
-  };
-
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "oroborus" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "oroborus";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 37f84f0903c3..a642e69798c3 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -3,15 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.qtile;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.qtile;
 in
 
 {
-  options = {
-    services.xserver.windowManager.qtile.enable = mkEnableOption "qtile";
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "qtile" wmcfg.enable) {
     services.xserver.windowManager.session = [{
       name = "qtile";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/ratpoison.nix b/nixos/modules/services/x11/window-managers/ratpoison.nix
index 0d58481d4579..4e887739f374 100644
--- a/nixos/modules/services/x11/window-managers/ratpoison.nix
+++ b/nixos/modules/services/x11/window-managers/ratpoison.nix
@@ -3,16 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.ratpoison;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.ratpoison;
 in
 {
-  ###### interface
-  options = {
-    services.xserver.windowManager.ratpoison.enable = mkEnableOption "ratpoison";
-  };
-
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "ratpoison" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "ratpoison";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/sawfish.nix b/nixos/modules/services/x11/window-managers/sawfish.nix
index b988b5e1829e..51920c9be880 100644
--- a/nixos/modules/services/x11/window-managers/sawfish.nix
+++ b/nixos/modules/services/x11/window-managers/sawfish.nix
@@ -3,16 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.sawfish;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.sawfish;
 in
 {
-  ###### interface
-  options = {
-    services.xserver.windowManager.sawfish.enable = mkEnableOption "sawfish";
-  };
-
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "sawfish" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "sawfish";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/spectrwm.nix b/nixos/modules/services/x11/window-managers/spectrwm.nix
index a1dc298d2426..e221167d5221 100644
--- a/nixos/modules/services/x11/window-managers/spectrwm.nix
+++ b/nixos/modules/services/x11/window-managers/spectrwm.nix
@@ -4,15 +4,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.spectrwm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.spectrwm;
 in
 
 {
-  options = {
-    services.xserver.windowManager.spectrwm.enable = mkEnableOption "spectrwm";
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "spectrwm" wmcfg.enable) {
     services.xserver.windowManager = {
       session = [{
         name = "spectrwm";
diff --git a/nixos/modules/services/x11/window-managers/stumpwm.nix b/nixos/modules/services/x11/window-managers/stumpwm.nix
index 3d3f2e0028c0..b66b66ad179c 100644
--- a/nixos/modules/services/x11/window-managers/stumpwm.nix
+++ b/nixos/modules/services/x11/window-managers/stumpwm.nix
@@ -3,15 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.stumpwm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.stumpwm;
 in
 
 {
-  options = {
-    services.xserver.windowManager.stumpwm.enable = mkEnableOption "stumpwm";
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "stumpwm" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "stumpwm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/twm.nix b/nixos/modules/services/x11/window-managers/twm.nix
index fc09901aae3b..ccfe021b539b 100644
--- a/nixos/modules/services/x11/window-managers/twm.nix
+++ b/nixos/modules/services/x11/window-managers/twm.nix
@@ -4,22 +4,16 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.windowManager.twm;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.twm;
 
 in
 
 {
 
-  ###### interface
-
-  options = {
-    services.xserver.windowManager.twm.enable = mkEnableOption "twm";
-  };
-
-
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "twm" wmcfg.enable) {
 
     services.xserver.windowManager.session = singleton
       { name = "twm";
diff --git a/nixos/modules/services/x11/window-managers/windowlab.nix b/nixos/modules/services/x11/window-managers/windowlab.nix
index fb891a39fa41..77b5226d9975 100644
--- a/nixos/modules/services/x11/window-managers/windowlab.nix
+++ b/nixos/modules/services/x11/window-managers/windowlab.nix
@@ -1,16 +1,14 @@
 {lib, pkgs, config, ...}:
 
+with lib;
+
 let
-  cfg = config.services.xserver.windowManager.windowlab;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.windowlab;
 in
 
 {
-  options = {
-    services.xserver.windowManager.windowlab.enable =
-      lib.mkEnableOption "windowlab";
-  };
-
-  config = lib.mkIf cfg.enable {
+  config = mkIf (elem "windowlab" wmcfg.enable) {
     services.xserver.windowManager = {
       session =
         [{ name  = "windowlab";
diff --git a/nixos/modules/services/x11/window-managers/windowmaker.nix b/nixos/modules/services/x11/window-managers/windowmaker.nix
index b62723758056..3a3206e8bccf 100644
--- a/nixos/modules/services/x11/window-managers/windowmaker.nix
+++ b/nixos/modules/services/x11/window-managers/windowmaker.nix
@@ -3,16 +3,12 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.windowmaker;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.windowmaker;
 in
 {
-  ###### interface
-  options = {
-    services.xserver.windowManager.windowmaker.enable = mkEnableOption "windowmaker";
-  };
-
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "windowmaker" wmcfg.enable) {
     services.xserver.windowManager.session = singleton {
       name = "windowmaker";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/wmii.nix b/nixos/modules/services/x11/window-managers/wmii.nix
index 30c8df782245..2d03f51e4795 100644
--- a/nixos/modules/services/x11/window-managers/wmii.nix
+++ b/nixos/modules/services/x11/window-managers/wmii.nix
@@ -2,16 +2,12 @@
 
 with lib;
 let
-  inherit (lib) mkOption mkIf singleton;
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.wmii;
   wmii = pkgs.wmii_hg;
 in
 {
-  options = {
-    services.xserver.windowManager.wmii.enable = mkEnableOption "wmii";
-  };
-
-  config = mkIf cfg.enable {
+  config = mkIf (elem "wmii" wmcfg.enable) {
     services.xserver.windowManager.session = singleton
       # stop wmii by
       #   $wmiir xwrite /ctl quit
diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 6af88d4f645b..604a803edc23 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -2,8 +2,8 @@
 
 with lib;
 let
-  inherit (lib) mkOption mkIf optionals literalExample;
-  cfg = config.services.xserver.windowManager.xmonad;
+  wmcfg = config.services.xserver.windowManager;
+  cfg = wmcfg.xmonad;
   xmonad = pkgs.xmonad-with-packages.override {
     ghcWithPackages = cfg.haskellPackages.ghcWithPackages;
     packages = self: cfg.extraPackages self ++
@@ -14,7 +14,6 @@ in
 {
   options = {
     services.xserver.windowManager.xmonad = {
-      enable = mkEnableOption "xmonad";
       haskellPackages = mkOption {
         default = pkgs.haskellPackages;
         defaultText = "pkgs.haskellPackages";
@@ -50,7 +49,7 @@ in
       };
     };
   };
-  config = mkIf cfg.enable {
+  config = mkIf (elem "xmonad" wmcfg.enable) {
     services.xserver.windowManager = {
       session = [{
         name = "xmonad";
diff --git a/nixos/release.nix b/nixos/release.nix
index ab4e1aaf7d4d..3068421b2ad3 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -296,14 +296,13 @@ in rec {
       });
 
     kde = makeClosure ({ pkgs, ... }:
-      { services.xserver.enable = true;
-        services.xserver.displayManager.kdm.enable = true;
-        services.xserver.desktopManager.kde4.enable = true;
+      { 
+        services.xserver.desktopManager.enable = "kde4";
       });
 
     xfce = makeClosure ({ pkgs, ... }:
-      { services.xserver.enable = true;
-        services.xserver.desktopManager.xfce.enable = true;
+      { 
+        services.xserver.desktopManager.enable = "xfce";
       });
 
     # Linux/Apache/PostgreSQL/PHP stack.
diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index c5a7c165d126..6322cfd739e2 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -1,12 +1,9 @@
-{ services.xserver.enable = true;
-
+{ 
   # Automatically log in.
-  services.xserver.displayManager.auto.enable = true;
+  services.xserver.displayManager.enable = "slim";
+  services.xserver.displayManager.slim.autoLogin = true;
+  services.xserver.displayManager.slim.defaultUser = "root";
 
   # Use IceWM as the window manager.
-  services.xserver.windowManager.default = "icewm";
-  services.xserver.windowManager.icewm.enable = true;
-
-  # Don't use a desktop manager.
-  services.xserver.desktopManager.default = "none";
+  services.xserver.windowManager.enable = [ "icewm" ];
 }
diff --git a/nixos/tests/gnome3-gdm.nix b/nixos/tests/gnome3-gdm.nix
index 42425b57ba33..e02c5a1c34a8 100644
--- a/nixos/tests/gnome3-gdm.nix
+++ b/nixos/tests/gnome3-gdm.nix
@@ -11,14 +11,14 @@ import ./make-test.nix ({ pkgs, ...} : {
 
       services.xserver.enable = true;
 
+      services.xserver.displayManager.enable = "gdm";
       services.xserver.displayManager.gdm = {
-        enable = true;
         autoLogin = {
           enable = true;
           user = "alice";
         };
       };
-      services.xserver.desktopManager.gnome3.enable = true;
+      services.xserver.desktopManager.enable = [ "gnome3" ];
 
       virtualisation.memorySize = 512;
     };
diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
index 50e7f4eace3b..d481a590a9f8 100644
--- a/nixos/tests/gnome3.nix
+++ b/nixos/tests/gnome3.nix
@@ -11,9 +11,9 @@ import ./make-test.nix ({ pkgs, ...} : {
 
       services.xserver.enable = true;
 
-      services.xserver.displayManager.auto.enable = true;
-      services.xserver.displayManager.auto.user = "alice";
-      services.xserver.desktopManager.gnome3.enable = true;
+      services.xserver.displayManager.slim.autoLogin = true;
+      services.xserver.displayManager.slim.defaultUser = "alice";
+      services.xserver.desktopManager.enable = [ "gnome3" ];
 
       virtualisation.memorySize = 512;
     };
diff --git a/nixos/tests/i3wm.nix b/nixos/tests/i3wm.nix
index 4685992d7a05..734d5345fdfa 100644
--- a/nixos/tests/i3wm.nix
+++ b/nixos/tests/i3wm.nix
@@ -6,9 +6,9 @@ import ./make-test.nix ({ pkgs, ...} : {
 
   machine = { lib, pkgs, ... }: {
     imports = [ ./common/x11.nix ./common/user-account.nix ];
-    services.xserver.displayManager.auto.user = "alice";
-    services.xserver.windowManager.default = lib.mkForce "i3";
-    services.xserver.windowManager.i3.enable = true;
+    services.xserver.displayManager.slim.autoLogin = true;
+    services.xserver.displayManager.slim.defaultUser = "alice";
+    services.xserver.windowManager.enable = lib.mkForce [ "i3" ];
   };
 
   testScript = { nodes, ... }: ''
diff --git a/nixos/tests/kde4.nix b/nixos/tests/kde4.nix
index 2693fb4fbf0a..478c84001db7 100644
--- a/nixos/tests/kde4.nix
+++ b/nixos/tests/kde4.nix
@@ -11,13 +11,10 @@ import ./make-test.nix ({ pkgs, ... }: {
 
       virtualisation.memorySize = 1024;
 
-      services.xserver.enable = true;
-
       services.httpd.enable = true;
       services.httpd.adminAddr = "foo@example.org";
       services.httpd.documentRoot = "${pkgs.valgrind.doc}/share/doc/valgrind/html";
 
-      services.xserver.displayManager.kdm.enable = true;
       services.xserver.displayManager.kdm.extraConfig =
         ''
           [X-:0-Core]
@@ -26,7 +23,7 @@ import ./make-test.nix ({ pkgs, ... }: {
           AutoLoginPass=foobar
         '';
 
-      services.xserver.desktopManager.kde4.enable = true;
+      services.xserver.desktopManager.enable = [ "kde4" ];
 
       # Include most of KDE. We don't really test these here, but at
       # least they should build.
diff --git a/nixos/tests/lightdm.nix b/nixos/tests/lightdm.nix
index 97ec79406b88..b8fa41e9dd96 100644
--- a/nixos/tests/lightdm.nix
+++ b/nixos/tests/lightdm.nix
@@ -6,11 +6,7 @@ import ./make-test.nix ({ pkgs, ...} : {
 
   machine = { lib, ... }: {
     imports = [ ./common/user-account.nix ];
-    services.xserver.enable = true;
-    services.xserver.displayManager.lightdm.enable = true;
-    services.xserver.windowManager.default = "icewm";
-    services.xserver.windowManager.icewm.enable = true;
-    services.xserver.desktopManager.default = "none";
+    services.xserver.windowManager.enable = [ "icewm" ];
   };
 
   enableOCR = true;
diff --git a/nixos/tests/phabricator.nix b/nixos/tests/phabricator.nix
index 3bf83ab66655..8a9aaa6bee01 100644
--- a/nixos/tests/phabricator.nix
+++ b/nixos/tests/phabricator.nix
@@ -54,7 +54,7 @@ import ./make-test.nix ({ pkgs, ... }: {
     client =
       { config, pkgs, ... }:
       { imports = [ ./common/x11.nix ];
-        services.xserver.desktopManager.kde4.enable = true;
+        services.xserver.desktopManager.enable = [ "kde4" ];
       };
   };
 
diff --git a/nixos/tests/sddm-kde5.nix b/nixos/tests/sddm-kde5.nix
index f97a6d12b63c..c59e7d40493e 100644
--- a/nixos/tests/sddm-kde5.nix
+++ b/nixos/tests/sddm-kde5.nix
@@ -6,18 +6,13 @@ import ./make-test.nix ({ pkgs, ...} : {
 
   machine = { lib, ... }: {
     imports = [ ./common/user-account.nix ];
-    services.xserver.enable = true;
-    services.xserver.displayManager.sddm = {
+    services.xserver.displayManager.enable = "sddm";
+    services.xserver.displayManager.sddm.autoLogin = {
       enable = true;
-      autoLogin = {
-        enable = true;
-        user = "alice";
-      };
+      user = "alice";
     };
-    services.xserver.windowManager.default = "icewm";
-    services.xserver.windowManager.icewm.enable = true;
-    services.xserver.desktopManager.default = "none";
-    services.xserver.desktopManager.kde5.enable = true;
+    services.xserver.windowManager.enable = [ "icewm" ];
+    services.xserver.desktopManager.enable = [ "kde5" ];
   };
 
   enableOCR = true;
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index 22a9e1bd2c7c..622771d67d20 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -6,17 +6,12 @@ import ./make-test.nix ({ pkgs, ...} : {
 
   machine = { lib, ... }: {
     imports = [ ./common/user-account.nix ];
-    services.xserver.enable = true;
-    services.xserver.displayManager.sddm = {
+    services.xserver.displayManager.enable = "sddm";
+    services.xserver.displayManager.sddm.autoLogin = {
       enable = true;
-      autoLogin = {
-        enable = true;
-        user = "alice";
-      };
+      user = "alice";
     };
-    services.xserver.windowManager.default = "icewm";
-    services.xserver.windowManager.icewm.enable = true;
-    services.xserver.desktopManager.default = "none";
+    services.xserver.windowManager.enable = [ "icewm" ];
   };
 
   enableOCR = true;
diff --git a/nixos/tests/trac.nix b/nixos/tests/trac.nix
index e7d9759ae0cc..04671c4207c4 100644
--- a/nixos/tests/trac.nix
+++ b/nixos/tests/trac.nix
@@ -45,7 +45,7 @@ import ./make-test.nix ({ pkgs, ... }: {
     client =
       { config, pkgs, ... }:
       { imports = [ ./common/x11.nix ];
-        services.xserver.desktopManager.kde4.enable = true;
+        services.xserver.desktopManager.enable = "kde4";
       };
   };
 
diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index c8b18f122658..17dbca77369d 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -9,12 +9,11 @@ import ./make-test.nix ({ pkgs, ...} : {
 
     { imports = [ ./common/user-account.nix ];
 
-      services.xserver.enable = true;
+      services.xserver.displayManager.enable = "slim";
+      services.xserver.displayManager.slim.autoLogin = true;
+      services.xserver.displayManager.slim.defaultUser = "alice";
 
-      services.xserver.displayManager.auto.enable = true;
-      services.xserver.displayManager.auto.user = "alice";
-
-      services.xserver.desktopManager.xfce.enable = true;
+      services.xserver.desktopManager.enable = [ "xfce" ];
 
       environment.systemPackages = [ pkgs.xorg.xmessage ];
     };
