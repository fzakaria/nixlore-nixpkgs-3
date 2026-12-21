From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] nixos/edgepad: init module
Date: Mon, 21 Dec 2026 21:35:01 +0000
Message-ID: <605724.patch.b201cb4c6740@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/b201cb4c674071619f39add0ab963b45f5440822
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |   3 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/edgepad.md    |  46 ++++++++
 nixos/modules/services/hardware/edgepad.nix   | 105 ++++++++++++++++++
 5 files changed, 157 insertions(+)
 create mode 100644 nixos/modules/services/hardware/edgepad.md
 create mode 100644 nixos/modules/services/hardware/edgepad.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 2cd852b0934a..6c780b2b8a4d 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,7 @@
 {
+  "module-edgepad": [
+    "index.html#module-edgepad"
+  ],
   "module-services-jellystat": [
     "index.html#module-services-jellystat"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1bb7f22e75ae..a892da027942 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3d8731749ef2..07104ce92cfd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -714,6 +714,7 @@
   ./services/hardware/deepcool-digital-linux.nix
   ./services/hardware/dell-bios-fan-control.nix
   ./services/hardware/display.nix
+  ./services/hardware/edgepad.nix
   ./services/hardware/fancontrol.nix
   ./services/hardware/framework-control.nix
   ./services/hardware/freefall.nix
diff --git a/nixos/modules/services/hardware/edgepad.md b/nixos/modules/services/hardware/edgepad.md
new file mode 100644
index 000000000000..5b8994bedabd
--- /dev/null
+++ b/nixos/modules/services/hardware/edgepad.md
@@ -0,0 +1,46 @@
+# Edgepad {#module-edgepad}
+
+[Edgepad](https://github.com/assembledev/edgepad) maps touchpad edge gestures to commands.
+
+This example binds the left edge to PipeWire volume control for `alice`.
+
+```nix
+{ pkgs, ... }:
+{
+  services.edgepad = {
+    enable = true;
+    users.alice.settings = {
+      device = "auto";
+      sliders = [
+        {
+          zone = "left";
+          up = [
+            "${pkgs.wireplumber}/bin/wpctl"
+            "set-volume"
+            "@DEFAULT_AUDIO_SINK@"
+            "3%+"
+          ];
+          down = [
+            "${pkgs.wireplumber}/bin/wpctl"
+            "set-volume"
+            "@DEFAULT_AUDIO_SINK@"
+            "3%-"
+          ];
+        }
+      ];
+    };
+  };
+}
+```
+
+Logind grants the active seat user access to the touchpad and `/dev/uinput`.
+The service starts with `graphical-session.target`. Check it from the user's session:
+
+```sh
+systemctl --user status edgepad.service
+edgepad doctor --config "/etc/edgepad/$USER.toml"
+```
+
+Stop the daemon with `systemctl --user stop edgepad.service` to release the touchpad.
+See the [upstream configuration reference](https://github.com/assembledev/edgepad/blob/main/docs/configuration.md)
+for more settings.
diff --git a/nixos/modules/services/hardware/edgepad.nix b/nixos/modules/services/hardware/edgepad.nix
new file mode 100644
index 000000000000..bcb33132b8a9
--- /dev/null
+++ b/nixos/modules/services/hardware/edgepad.nix
@@ -0,0 +1,105 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.edgepad;
+  format = pkgs.formats.toml { };
+  configFile = user: "edgepad/${user}.toml";
+  userConfig = "/etc/${configFile "%u"}";
+  hasBindings = bindings: builtins.isList bindings && bindings != [ ];
+in
+{
+  meta = {
+    maintainers = [ lib.maintainers.assembledev ];
+    doc = ./edgepad.md;
+  };
+
+  options.services.edgepad = {
+    enable = lib.mkEnableOption "Edgepad touchpad edge gestures";
+    package = lib.mkPackageOption pkgs "edgepad" { };
+
+    users = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          options.settings = lib.mkOption {
+            type = format.type;
+            default = { };
+            example = {
+              device = "auto";
+              gestures = [
+                {
+                  zone = "left";
+                  direction = "tap";
+                  action = [
+                    "notify-send"
+                    "Edgepad"
+                  ];
+                }
+              ];
+            };
+            description = ''
+              Edgepad TOML settings for this user. The generated file is in the
+              Nix store and can be read by other users.
+            '';
+          };
+        }
+      );
+      default = { };
+      description = "Normal local users for whom Edgepad starts in the graphical session.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.users != { };
+        message = "services.edgepad.users must configure at least one user.";
+      }
+      {
+        assertion = lib.all (user: config.users.users.${user}.isNormalUser or false) (
+          lib.attrNames cfg.users
+        );
+        message = "services.edgepad.users must refer to normal users defined in users.users.";
+      }
+    ]
+    ++ lib.mapAttrsToList (user: userCfg: {
+      assertion =
+        hasBindings (userCfg.settings.gestures or [ ]) || hasBindings (userCfg.settings.sliders or [ ]);
+      message = "services.edgepad.users.${user}.settings must define at least one gesture or slider.";
+    }) cfg.users;
+
+    boot.kernelModules = [ "uinput" ];
+    services.udev.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc = lib.mapAttrs' (
+      user: userCfg:
+      lib.nameValuePair (configFile user) {
+        source = format.generate "edgepad-${user}.toml" userCfg.settings;
+      }
+    ) cfg.users;
+
+    systemd.user.services.edgepad = {
+      description = "Edgepad touchpad edge gesture daemon";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      unitConfig.ConditionPathExists = userConfig;
+      restartTriggers = lib.mapAttrsToList (
+        user: _: config.environment.etc.${configFile user}.source
+      ) cfg.users;
+
+      serviceConfig = {
+        Type = "notify";
+        NotifyAccess = "main";
+        ExecStart = "${lib.getExe cfg.package} daemon --config ${userConfig}";
+        TimeoutStartSec = "45s";
+        Restart = "on-failure";
+        RestartSec = "1s";
+      };
+    };
+  };
+}
