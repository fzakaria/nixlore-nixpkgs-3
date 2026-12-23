From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/lact: fix declarative settings
Date: Wed, 23 Dec 2026 20:11:22 +0000
Message-ID: <606606.patch.efdf223079af@nixpkgs.nixlore.dev>
In-Reply-To: <606606@nixpkgs.nixlore.dev>
References: <606606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606606/commits/efdf223079af030dba5673455450122f85c5a9fb
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../manual/release-notes/rl-2705.section.md   |  3 +
 nixos/modules/services/hardware/lact.nix      | 44 ++++++++++-
 nixos/tests/lact.nix                          | 76 ++++++++++++++++---
 3 files changed, 110 insertions(+), 13 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 14bb6a22e7be..84fb2b4d3628 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -169,6 +169,9 @@
 
 - The Limine boot menu layout can now be adjusted: {option}`boot.loader.limine.expandGenerations` controls whether the generation folders start expanded, and {option}`boot.loader.limine.extraEntriesPosition` can place {option}`boot.loader.limine.extraEntries` before the generation folders.
 
+- [](#opt-services.lact.settings) now sets `daemon.admin_group` to `"wheel"` by default, so members of `wheel` can control the LACT daemon when settings are declared. Set `daemon.admin_group` to use another group.
+  The generated {file}`/etc/lact/config.yaml` is now writable. Changes made through the GUI apply until the next activation or reboot, when the declared settings are restored.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
index e797892b585f..df4dcc195fab 100644
--- a/nixos/modules/services/hardware/lact.nix
+++ b/nixos/modules/services/hardware/lact.nix
@@ -7,7 +7,18 @@
 let
   cfg = config.services.lact;
   configFormat = pkgs.formats.yaml { };
-  configFile = configFormat.generate "lact-config.yaml" cfg.settings;
+  defaultSettings = {
+    version = 7;
+    daemon = {
+      admin_group = "wheel";
+      log_level = "info";
+    };
+  };
+  settings = lib.recursiveUpdate defaultSettings cfg.settings;
+  # Inspired by https://github.com/Atemu/nixos-config/blob/287eae40b569b229eebea8b89aea21030560eb64/modules/lact/module.nix#L11-L21
+  configFile = pkgs.runCommand "lact-config.yaml" { nativeBuildInputs = [ pkgs.yj ]; } ''
+    yj -jy -k < ${(pkgs.formats.json { }).generate "lact-config.json" settings} > $out
+  '';
 in
 {
   meta.maintainers = [ lib.maintainers.johnrtitor ];
@@ -33,16 +44,40 @@ in
         freeformType = configFormat.type;
       };
 
+      example = lib.literalExpression ''
+        {
+          gpus."1002:744C-1DA2:E471-0000:03:00.0" = {
+            fan_control_enabled = true;
+            fan_control_settings = {
+              mode = "curve";
+              curve = {
+                "40" = 0.2;
+                "60" = 0.5;
+                "80" = 1.0;
+              };
+            };
+          };
+        }
+      '';
+
       description = ''
-        Settings for LACT.
+        Settings for LACT, see
+        <https://github.com/ilya-zlobintsev/LACT/blob/master/docs/CONFIG.md>
+        for supported values.
 
         The easiest method of acquiring the settings is to delete
         {file}`/etc/lact/config.yaml`, enter your settings and look
         at the file.
 
+        When `settings` is populated, `version` defaults to `${toString defaultSettings.version}`,
+        `daemon.log_level` to `"${defaultSettings.daemon.log_level}"` and
+        `daemon.admin_group` to `"${defaultSettings.daemon.admin_group}"`.
+        Numeric attribute names, such as the temperatures of a fan curve,
+        are written as integer keys.
+
         ::: {.note}
-        When `settings` is populated, the config file will be a symbolic link
-        and thus LACT daemon will not be able to modify it through the GUI.
+        When `settings` is populated, changes made through the GUI are
+        overwritten on the next activation or reboot.
         :::
       '';
     };
@@ -53,6 +88,7 @@ in
     systemd.packages = [ cfg.package ];
 
     environment.etc."lact/config.yaml" = lib.mkIf (cfg.settings != { }) {
+      mode = "0644";
       source = configFile;
     };
 
diff --git a/nixos/tests/lact.nix b/nixos/tests/lact.nix
index ebfda66ad11e..6fb1e7bac21d 100644
--- a/nixos/tests/lact.nix
+++ b/nixos/tests/lact.nix
@@ -1,18 +1,76 @@
 { pkgs, ... }:
+let
+  gpu = "1002:744C-1DA2:E471-0000:03:00.0";
+in
 {
   name = "lact";
   meta = {
     inherit (pkgs.lact.meta) maintainers;
   };
 
-  nodes.machine =
-    { config, pkgs, ... }:
-    {
-      services.lact.enable = true;
-    };
+  nodes = {
+    machine.services.lact.enable = true;
 
-  testScript = ''
-    machine.wait_for_unit("lactd.service")
-    machine.wait_for_file("/run/lactd.sock")
-  '';
+    declarative =
+      { pkgs, ... }:
+      {
+        services.lact = {
+          enable = true;
+          settings = {
+            auto_switch_profiles = true;
+            gpus.${gpu} = {
+              fan_control_enabled = true;
+              fan_control_settings = {
+                mode = "curve";
+                static_speed = 0.5;
+                temperature_key = "edge";
+                interval_ms = 500;
+                curve = {
+                  "40" = 0.3;
+                  "80" = 1.0;
+                };
+              };
+            };
+            profiles.gaming.rule.type = "gamemode";
+          };
+        };
+
+        systemd.services.lactd.environment._LACT_DRM_SYSFS_PATH =
+          "${pkgs.lact.src}/tests/snapshots/amd/rx7900xtx";
+
+        users.users.alice = {
+          isNormalUser = true;
+          extraGroups = [ "wheel" ];
+          linger = true;
+          uid = 1000;
+        };
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      declaredConfig = nodes.declarative.environment.etc."lact/config.yaml".source;
+    in
+    ''
+      start_all()
+
+      machine.wait_for_unit("lactd.service")
+      machine.wait_for_file("/run/lactd.sock")
+      machine.succeed("lact cli list")
+      machine.succeed("grep -xF \"$(grep '^version:' ${declaredConfig})\" /etc/lact/config.yaml")
+
+      declarative.wait_for_unit("lactd.service")
+      declarative.wait_until_succeeds("su - alice -c 'lact cli list' | grep -F '${gpu}'", timeout=30)
+
+      with subtest("the declared configuration is loaded"):
+          declarative.succeed("su - alice -c 'lact cli profile list' | grep gaming")
+          declarative.succeed("grep -E '^ +40: 0.3$' /etc/lact/config.yaml")
+          declarative.succeed("systemctl show -P NRestarts lactd.service | grep -x 0")
+
+      with subtest("the daemon can save its configuration"):
+          declarative.succeed("lact cli profile auto-switch disable")
+          declarative.succeed("grep 'auto_switch_profiles: false' /etc/lact/config.yaml")
+          declarative.succeed("lact cli profile auto-switch enable")
+    '';
 }
