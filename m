From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] dunst service: init
Date: Mon, 03 Oct 2016 04:10:32 +0000
Message-ID: <19183.patch.a44a0ee9fe43@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183/commits/a44a0ee9fe430c0da558cbf39081f6f906ebc3d8
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * user level service
 * modelled on redshift
---
 nixos/modules/module-list.nix        |   1 +
 nixos/modules/services/x11/dunst.nix | 107 +++++++++++++++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 nixos/modules/services/x11/dunst.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fd42d335bb82..dfd21747bf47 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -500,6 +500,7 @@
   ./services/web-servers/zope2.nix
   ./services/x11/colord.nix
   ./services/x11/compton.nix
+  ./services/x11/dunst.nix
   ./services/x11/unclutter.nix
   ./services/x11/desktop-managers/default.nix
   ./services/x11/display-managers/auto.nix
diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
new file mode 100644
index 000000000000..d03c18b0518e
--- /dev/null
+++ b/nixos/modules/services/x11/dunst.nix
@@ -0,0 +1,107 @@
+{ config, lib, pkgs, ... }:
+
+# Maintainer: siddharthist
+with lib;
+
+let
+  cfg = config.services.dunst;
+  notNull = a: ! isNull a;
+  dunstConf = with cfg; pkgs.writeText "dunst.conf" ''
+    [global]
+      ${optionalString (notNull font) ''font = "${cfg.font}"''}
+      ${optionalString (notNull allowMarkup) ''allow_markup = "${builtins.toString cfg.allowMarkup}"''}
+      ${optionalString (notNull format) ''format = "${format}"''}
+      ${optionalString (notNull alignment) ''alignment = "${alignment}"''}
+      ${optionalString (notNull geometry) ''geometry = "${geometry}"''}
+      ${optionalString (notNull transparency) ''transparency = "${builtins.toString transparency}"''}
+    ${extraConfig}
+  '';
+in {
+  ###### interface
+
+  options.services.dunst = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = "Whether to enable Dunst: ${pkgs.dunst.meta.description}.";
+    };
+
+    font = mkOption {
+      type = with types; nullOr string;
+      default = null;
+      example = "Fira Code 20";
+      description = "The font that dunst will use in notifications.";
+    };
+
+    allowMarkup = mkOption {
+      type = with types; nullOr bool;
+      default = null;
+      example = true;
+      description = "Allow a small subset of html markup.";
+    };
+
+    format = mkOption {
+      type = with types; nullOr string;
+      default = null;
+      example = "<b>%s</b>\n%b";
+      description = "The format of the message (see the Dunst documentation).";
+    };
+
+    alignment = mkOption {
+      type = with types; nullOr (enum [ "left" "center" "right" ]);
+      default = "left";
+      example = "right";
+      description = "Alignment of text within notification.";
+    };
+
+    geometry = mkOption {
+      type = with types; nullOr string;
+      default = null;
+      example = "500x300-40+40";
+      description = "The geometry of the window: [{width}]x{height}[+/-{x}+/-{y}]";
+    };
+
+    transparency = mkOption {
+      type = with types; nullOr int;
+      default = null;
+      example = 10;
+      description = "The transparency of the window.  Range: [0; 100].";
+    };
+
+    extraConfig = mkOption {
+      type = types.string;
+      default = "";
+      description = "Extra configuration to append to the config file.";
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.dunst;
+      defaultText = "pkgs.dunst";
+      description = "dunst derivation to use.";
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.dunst ];
+
+    systemd.user.services.dunst = {
+      #after = [ "graphical.target" ];
+      description = "Dunst: lightweight and customizable notification daemon";
+      wantedBy = [ "default.target" ];
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/dunst -config ${dunstConf}";
+        Restart = "always";
+        RestartSec = 3;
+      };
+      environment.DISPLAY = ":${toString (
+          let display = config.services.xserver.display;
+          in if display != null then display else 0
+        )}";
+      };
+  };
+}
