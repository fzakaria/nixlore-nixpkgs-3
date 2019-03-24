From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dunst: init
Date: Sun, 24 Mar 2019 15:11:34 +0000
Message-ID: <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
In-Reply-To: <58209@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209/commits/96440760a5ec51fe249b93d7ead757b9980bc593
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |   1 +
 nixos/modules/services/x11/dunst.nix | 137 +++++++++++++++++++++++++++
 2 files changed, 138 insertions(+)
 create mode 100644 nixos/modules/services/x11/dunst.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 15990177d741..b8256098c9ef 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -838,6 +838,7 @@
   ./services/x11/hardware/wacom.nix
   ./services/x11/gdk-pixbuf.nix
   ./services/x11/redshift.nix
+  ./services/x11/dunst.nix
   ./services/x11/urxvtd.nix
   ./services/x11/window-managers/awesome.nix
   ./services/x11/window-managers/default.nix
diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
new file mode 100644
index 000000000000..a7417e6d69a7
--- /dev/null
+++ b/nixos/modules/services/x11/dunst.nix
@@ -0,0 +1,137 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+   cfg = config.services.dunst;
+   reservedSections = [
+     "global" "experimental" "frame" "shortcuts"
+     "urgency_low" "urgency_normal" "urgency_critical"
+   ];
+in {
+
+options.services.dunst = {
+
+  enable = mkEnableOption "the dunst notifications daemon";
+
+  iconDirs = mkOption {
+    type = with types; listOf path;
+    default = [];
+    example = literalExample ''
+      [ "''${pkgs.gnome3.adwaita-icon-theme}/share/icons/Adwaita/48x48" ]
+    '';
+    description = ''
+      Paths to icon folders.
+    '';
+  };
+
+  extraArgs = mkOption {
+    type = with types; listOf str;
+    default = [];
+    description = ''
+      Extra command line options for dunst
+    '';
+  };
+
+  globalConfig = mkOption {
+    type = with types; attrsOf str;
+    default = {};
+    description = ''
+      The global configuration section for dunst.
+    '';
+  };
+
+  shortcutConfig = mkOption {
+    type = with types; attrsOf str;
+    default = {};
+    description = ''
+      The shortcut configuration for dunst.
+    '';
+  };
+
+  urgencyConfig = {
+    low = mkOption {
+      type = with types; attrsOf str;
+      default = {};
+      description = ''
+        The low urgency section of the dunst configuration.
+      '';
+    };
+    normal = mkOption {
+      type = with types; attrsOf str;
+      default = {};
+      description = ''
+        The normal urgency section of the dunst configuration.
+      '';
+    };
+    critical = mkOption {
+      type = with types; attrsOf str;
+      default = {};
+      description = ''
+        The critical urgency section of the dunst configuration.
+      '';
+    };
+  };
+
+  rules = mkOption {
+    type = with types; attrsOf (attrsOf str);
+    default = {};
+    description = ''
+       These rules allow the conditional modification of notifications.
+
+       Note that rule names may not be one of the following
+       keywords already used internally:
+         ${concatStringsSep ", " reservedSections}
+       There are 2 parts in configuring a rule: Defining when a rule
+       matches and should apply (called filtering in the man page)
+       and then the actions that should be taken when the rule is
+       matched (called modifying in the man page).
+    '';
+    example = literalExample ''
+      signed_off = {
+        appname = "Pidgin";
+        summary = "*signed off*";
+        urgency = "low";
+        script = "pidgin-signed-off.sh";
+      };
+    '';
+  };
+
+};
+
+config =
+  let
+    dunstConfig = lib.generators.toINI {} allOptions;
+    allOptions = {
+      global = cfg.globalConfig;
+      shortcut = cfg.shortcutConfig;
+      urgency_normal = cfg.urgencyConfig.normal;
+      urgency_low = cfg.urgencyConfig.low;
+      urgency_critical = cfg.urgencyConfig.critical;
+    } // cfg.rules;
+
+    iconPath = concatStringsSep ":" cfg.iconDirs;
+
+    dunst-args = [
+      "-config" (pkgs.writeText "dunstrc" dunstConfig)
+      "-icon_path" iconPath
+    ] ++ cfg.extraArgs;
+
+  in mkIf cfg.enable {
+
+    assertions = flip mapAttrsToList cfg.rules (name: conf: {
+      assertion = ! elem name reservedSections;
+      message = ''
+        dunst config: ${name} is a reserved keyword. Please choose
+        a different name for the rule.
+      '';
+    });
+
+    systemd.user.services.dunst.serviceConfig.ExecStart = [ "" "${pkgs.dunst}/bin/dunst ${escapeShellArgs dunst-args}" ];
+    # [ "" ... ] is needed to overwrite the ExecStart directive from the upstream service file
+
+    systemd.packages = [ pkgs.dunst ];
+    services.dbus.packages = [ pkgs.dunst ];
+  };
+
+}
