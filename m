From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce4-screensaver: init at 0.1.8
Date: Fri, 27 Sep 2019 21:39:05 +0000
Message-ID: <69705.patch.5728206539b9@nixpkgs.nixlore.dev>
In-Reply-To: <69705@nixpkgs.nixlore.dev>
References: <69705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69705/commits/5728206539b90d4056657bdd99efd2b2aee02576
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and adaptations to xfce4-14 module
---
 .../x11/desktop-managers/xfce4-14.nix         |  6 +++++-
 pkgs/desktops/xfce4-14/default.nix            |  2 ++
 .../xfce4-14/xfce4-screensaver/default.nix    | 20 +++++++++++++++++++
 3 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/xfce4-14/xfce4-screensaver/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
index 57d1268d655a..45f931c9b819 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
@@ -87,7 +87,10 @@ in
     ] # TODO: NetworkManager doesn't belong here
       ++ optional config.networking.networkmanager.enable networkmanagerapplet
       ++ optional config.hardware.pulseaudio.enable xfce4-pulseaudio-plugin
-      ++ optional config.powerManagement.enable xfce4-power-manager
+      ++ optionals config.powerManagement.enable [
+        xfce4-power-manager
+        xfce4-screensaver
+      ]
       ++ optional cfg.enableXfwm xfwm4
       ++ optionals (!cfg.noDesktop) [
         xfce4-panel
@@ -139,6 +142,7 @@ in
     services.tumbler.enable = true;
     services.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
     services.xserver.libinput.enable = mkDefault true; # used in xfce4-settings-manager
+    services.dbus.packages = optional (config.powerManagement.enable) pkgs.xfce4-14.xfce4-screensaver;
 
     # Enable default programs
     programs.dconf.enable = true;
diff --git a/pkgs/desktops/xfce4-14/default.nix b/pkgs/desktops/xfce4-14/default.nix
index 294dfa92c798..b69938d532a4 100644
--- a/pkgs/desktops/xfce4-14/default.nix
+++ b/pkgs/desktops/xfce4-14/default.nix
@@ -72,6 +72,8 @@ makeScope newScope (self: with self; {
     inherit (gnome3) libsoup;
   };
 
+  xfce4-screensaver = callPackage ./xfce4-screensaver { };
+
   xfce4-session = callPackage ./xfce4-session { };
   xinitrc = "${xfce4-session}/etc/xdg/xfce4/xinitrc";
 
diff --git a/pkgs/desktops/xfce4-14/xfce4-screensaver/default.nix b/pkgs/desktops/xfce4-14/xfce4-screensaver/default.nix
new file mode 100644
index 000000000000..979c83c80911
--- /dev/null
+++ b/pkgs/desktops/xfce4-14/xfce4-screensaver/default.nix
@@ -0,0 +1,20 @@
+{ mkXfceDerivation, python3, exo, gtk3, libxfce4ui, dbus-glib, libxklavier, gobject-introspection, xorg, xfconf, garcon, libwnck3, xrandr, pam, systemd }:
+
+mkXfceDerivation {
+  category = "apps";
+  pname = "xfce4-screensaver";
+  version = "0.1.8";
+
+  sha256 = "09asaha1d65965abxmxhrjb0mmz5ig0c2642lcb09kn22jsg7iw5";
+
+  prePatch = ''
+    sed -i "s@^DBUS_SESSION_SERVICE_DIR=.*@DBUS_SESSION_SERVICE_DIR=$out/share/dbus-1/services@" configure.ac
+  '';
+
+  buildInputs = [ 
+    (python3.withPackages(ps: [ps.pygobject3])) gobject-introspection
+    exo gtk3 dbus-glib libxklavier libxfce4ui xfconf garcon xorg.libXScrnSaver libwnck3 xrandr
+    # optional
+    pam systemd
+  ];
+}
