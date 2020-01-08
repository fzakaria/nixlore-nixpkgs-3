From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/lightdm-deepin-greeter: init
Date: Wed, 08 Jan 2020 01:05:18 +0000
Message-ID: <77293.patch.841e66750985@nixpkgs.nixlore.dev>
In-Reply-To: <77293@nixpkgs.nixlore.dev>
References: <77293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77293/commits/841e66750985a42b7af47d49ddf8bce463fa80ea
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xgreeters is provided in dde-session-ui's passthru.
---
 .../lightdm-greeters/deepin.nix               | 39 +++++++++++++++++++
 .../services/x11/display-managers/lightdm.nix |  1 +
 .../deepin/dde-session-ui/default.nix         | 13 ++++++-
 3 files changed, 51 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/x11/display-managers/lightdm-greeters/deepin.nix

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/deepin.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/deepin.nix
new file mode 100644
index 000000000000..d4a2b6bc0145
--- /dev/null
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/deepin.nix
@@ -0,0 +1,39 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  dmcfg = config.services.xserver.displayManager;
+  ldmcfg = dmcfg.lightdm;
+  cfg = ldmcfg.greeters.deepin;
+
+in
+{
+  options = {
+
+    services.xserver.displayManager.lightdm.greeters.deepin = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable lightdm-deepin-greeter as the lightdm greeter.
+        '';
+      };
+
+    };
+
+  };
+
+  config = mkIf (ldmcfg.enable && cfg.enable) {
+
+    services.xserver.displayManager.lightdm.greeters.gtk.enable = false;
+
+    services.xserver.displayManager.lightdm.greeter = mkDefault {
+      package = pkgs.deepin.dde-session-ui.xgreeters;
+      name = "lightdm-deepin-greeter";
+    };
+
+  };
+}
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index f7face0adb7e..93722165f9cb 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -77,6 +77,7 @@ in
     ./lightdm-greeters/mini.nix
     ./lightdm-greeters/enso-os.nix
     ./lightdm-greeters/pantheon.nix
+    ./lightdm-greeters/deepin.nix
   ];
 
   options = {
diff --git a/pkgs/desktops/deepin/dde-session-ui/default.nix b/pkgs/desktops/deepin/dde-session-ui/default.nix
index 699403567b7b..f6088a0a9488 100644
--- a/pkgs/desktops/deepin/dde-session-ui/default.nix
+++ b/pkgs/desktops/deepin/dde-session-ui/default.nix
@@ -3,12 +3,14 @@
   deepin-gettext-tools, deepin-icon-theme, deepin-wallpapers, dtkcore,
   dtkwidget, gnugrep, gsettings-qt, lightdm_qt,
   onboard, qtsvg, qttools, qtx11extras, setxkbmap, utillinux, which,
-  xkeyboard_config, xorg, xrandr, wrapGAppsHook }:
+  xkeyboard_config, xorg, xrandr, wrapGAppsHook, linkFarm, dde-session-ui }:
 
 mkDerivation rec {
   pname = "dde-session-ui";
   version = "5.0.0";
 
+  name = "${pname}-${version}";
+
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
@@ -113,7 +115,14 @@ mkDerivation rec {
     searchHardCodedPaths $out  # debugging
   '';
 
-  passthru.updateScript = deepin.updateScript { name = "${pname}-${version}"; };
+  passthru = {
+    updateScript = deepin.updateScript { inherit name; };
+
+    xgreeters = linkFarm "deepin-greeter-xgreeters" [{
+      path = "${dde-session-ui}/share/xgreeters/lightdm-deepin-greeter.desktop";
+      name = "lightdm-deepin-greeter.desktop";
+    }];
+  };
 
   meta = with stdenv.lib; {
     description = "Deepin desktop-environment - Session UI module";
