From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/limnoria: replace supybot module
Date: Tue, 01 Dec 2026 00:05:13 +0000
Message-ID: <595870.patch.5ce04e3e26cf@nixpkgs.nixlore.dev>
In-Reply-To: <595870@nixpkgs.nixlore.dev>
References: <595870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595870/commits/5ce04e3e26cfa5e400360c642f0c126a3405a3e3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   5 +
 nixos/modules/module-list.nix                 |   2 +-
 .../modules/services/networking/limnoria.nix  | 191 ++++++++++++++++++
 nixos/modules/services/networking/supybot.nix | 175 ----------------
 nixos/tests/limnoria.nix                      |  14 +-
 5 files changed, 205 insertions(+), 182 deletions(-)
 create mode 100644 nixos/modules/services/networking/limnoria.nix
 delete mode 100644 nixos/modules/services/networking/supybot.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1bb7f22e75ae..827c6945e3ca 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -51,6 +51,11 @@
 
 - `programs.clash-verge` has been removed because the `clash-verge-rev` package was unmaintained and thus dropped from nixpkgs.
 
+- The `services.supybot` module has been replaced by the
+  [`services.limnoria`](options.html#opt-services.limnoria.enable) module. To
+  migrate move your state directory to `/var/lib/private/limnoria` and update
+  your configuration to the new module.
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3d8731749ef2..414a7bc12511 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1337,6 +1337,7 @@
   ./services/networking/liberaforms
   ./services/networking/libreqos.nix
   ./services/networking/libreswan.nix
+  ./services/networking/limnoria.nix
   ./services/networking/livekit-ingress.nix
   ./services/networking/livekit.nix
   ./services/networking/llama-swap.nix
@@ -1491,7 +1492,6 @@
   ./services/networking/stunnel.nix
   ./services/networking/sunshine.nix
   ./services/networking/supplicant.nix
-  ./services/networking/supybot.nix
   ./services/networking/suricata/default.nix
   ./services/networking/syncplay.nix
   ./services/networking/syncthing-relay.nix
diff --git a/nixos/modules/services/networking/limnoria.nix b/nixos/modules/services/networking/limnoria.nix
new file mode 100644
index 000000000000..8bd09ac7dd33
--- /dev/null
+++ b/nixos/modules/services/networking/limnoria.nix
@@ -0,0 +1,191 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    concatStringsSep
+    literalExpression
+    mapAttrsToList
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    mkRemovedOptionModule
+    optionalString
+    types
+    ;
+
+  inherit (utils)
+    escapeSystemdExecArgs
+    ;
+
+  cfg = config.services.limnoria;
+
+  finalPackage = cfg.package.override {
+    inherit (cfg) extraPackages;
+  };
+in
+{
+  imports = [
+    (mkRemovedOptionModule [ "services" "supybot" ] ''
+      The supybot module was renamed to limnoria. Migrate your state directory to /var/lib/private/limnoria and update to services.limnoria.
+    '')
+  ];
+
+  options = {
+    services.limnoria = {
+      enable = mkEnableOption "Limnoria, an IRC bot (previously known as Supybot)";
+
+      package = mkPackageOption pkgs "limnoria" { };
+
+      initialConfigFile = mkOption {
+        type = types.nullOr types.path;
+        description = ''
+          Initial configuration file to seed the limnoria configuration.
+
+          This means it is copied to {file}`/var/lib/limnoria/limnoria.cfg`,
+          if it does not exist, and then owned by the bot and mutable through
+          IRC commands.
+
+          This file can be generated interactively with
+          {command}`limnoria-wizard`.
+        '';
+      };
+
+      plugins = mkOption {
+        type = types.attrsOf types.path;
+        default = { };
+        description = ''
+          Extra plugins downloaded under the attribute name into the
+          {file}`plugins` directory.
+
+          :::{info}
+          Plugins need to be loaded once using the `load` command via IRC or by
+          modifying the configuration file.
+          :::
+        '';
+        example = literalExpression ''
+          let
+            supybot-plugins = pkgs.fetchFromGitHub {
+              owner = "ProgVal";
+              repo = "Supybot-plugins";
+              rev = "ca85f2a6ba7c05c85afef169c49addd46142292e";
+              hash = lib.fakeHash;
+            };
+          in
+          {
+            Wikipedia = "''${supybot-plugins}/Wikipedia";
+            Decide = ./supy-decide;
+          }
+        '';
+      };
+
+      extraArgs = mkOption {
+        type = types.attrs;
+        default = { };
+        description = ''
+          Extra arguments passed to the {command}`limnoria` process.
+        '';
+      };
+
+      extraPackages = mkOption {
+        type = types.functionTo (types.listOf types.package);
+        default = python3Packages: [ ];
+        defaultText = literalExpression "python3Packages: with python3Packages; [ ]";
+        example = literalExpression ''
+          python3Packages: with python3Packages; [
+            lxml
+            requests
+          ];
+        '';
+        description = ''
+          Extra Python modules to make available to Limnoria.
+
+          This is useful to satisfy plugin dependencies.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ finalPackage ];
+
+    systemd.services.limnoria = {
+      aliases = [ "supybot.service" ];
+      description = "Limnoria IRC bot";
+      documentation = [ "https://limnoria.readthedocs.io" ];
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        ${concatStringsSep "\n" (
+          mapAttrsToList (name: plugin: ''
+            ln -sfn ${toString plugin} plugins/${name}
+          '') cfg.plugins
+        )}
+        ${optionalString (cfg.initialConfigFile != null) ''
+          [ -e limnoria.cfg ] || install -m 0640 ${toString cfg.initialConfigFile} limnoria.cfg
+        ''}
+      '';
+      serviceConfig = {
+        ExecStart = escapeSystemdExecArgs (
+          [
+            (lib.getExe finalPackage)
+            "limnoria.cfg"
+          ]
+          ++ lib.cli.toCommandLineGNU { } cfg.extraArgs
+        );
+        StateDirectory = [
+          "limnoria"
+          "limnoria/plugins"
+        ];
+        StateDirectoryMode = "0700";
+        WorkingDirectory = "/var/lib/limnoria";
+        DynamicUser = true;
+        User = "limnoria";
+        Group = "limnoria";
+        Restart = "on-failure";
+        RestartSec = "10s";
+
+        CapabilityBoundingSet = "";
+        DeviceAllow = "";
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged @resources"
+        ];
+        SystemCallArchitectures = "native";
+        UMask = "0077";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/supybot.nix b/nixos/modules/services/networking/supybot.nix
deleted file mode 100644
index ab5863dd94b1..000000000000
--- a/nixos/modules/services/networking/supybot.nix
+++ /dev/null
@@ -1,175 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-
-let
-  cfg = config.services.supybot;
-  isStateDirHome = hasPrefix "/home/" cfg.stateDir;
-  isStateDirVar = cfg.stateDir == "/var/lib/supybot";
-  package = pkgs.limnoria.override {
-    inherit (cfg) extraPackages;
-  };
-in
-{
-  options = {
-
-    services.supybot = {
-
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Supybot, an IRC bot (also known as Limnoria).";
-      };
-
-      stateDir = mkOption {
-        type = types.path;
-        default =
-          if versionAtLeast config.system.stateVersion "20.09" then "/var/lib/supybot" else "/home/supybot";
-        defaultText = literalExpression "/var/lib/supybot";
-        description = "The root directory, logs and plugins are stored here";
-      };
-
-      configFile = mkOption {
-        type = types.path;
-        description = ''
-          Path to initial supybot config file. This can be generated by
-          running supybot-wizard.
-
-          Note: all paths should include the full path to the stateDir
-          directory (backup conf data logs logs/plugins plugins tmp web).
-        '';
-      };
-
-      plugins = mkOption {
-        type = types.attrsOf types.path;
-        default = { };
-        description = ''
-          Attribute set of additional plugins that will be symlinked to the
-          {file}`plugin` subdirectory.
-
-          Please note that you still need to add the plugins to the config
-          file (or with `!load`) using their attribute name.
-        '';
-        example = literalExpression ''
-          let
-            plugins = pkgs.fetchzip {
-              url = "https://github.com/ProgVal/Supybot-plugins/archive/57c2450c.zip";
-              sha256 = "077snf84ibnva3sbpzdfpfma6hcdw7dflwnhg6pw7mgnf0nd84qd";
-            };
-          in
-          {
-            Wikipedia = "''${plugins}/Wikipedia";
-            Decide = ./supy-decide;
-          }
-        '';
-      };
-
-      extraPackages = mkOption {
-        type = types.functionTo (types.listOf types.package);
-        default = p: [ ];
-        defaultText = literalExpression "p: []";
-        description = ''
-          Extra Python packages available to supybot plugins. The
-          value must be a function which receives the attrset defined
-          in {var}`python3Packages` as the sole argument.
-        '';
-        example = literalExpression "p: [ p.lxml p.requests ]";
-      };
-
-    };
-
-  };
-
-  config = mkIf cfg.enable {
-
-    environment.systemPackages = [ package ];
-
-    users.users.supybot = {
-      uid = config.ids.uids.supybot;
-      group = "supybot";
-      description = "Supybot IRC bot user";
-      home = cfg.stateDir;
-      isSystemUser = true;
-    };
-
-    users.groups.supybot = {
-      gid = config.ids.gids.supybot;
-    };
-
-    systemd.services.supybot = {
-      description = "Supybot, an IRC bot";
-      documentation = [ "https://limnoria.readthedocs.io/" ];
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      preStart = ''
-        # This needs to be created afresh every time
-        rm -f '${cfg.stateDir}/supybot.cfg.bak'
-      '';
-
-      startLimitIntervalSec = 5 * 60; # 5 min
-      startLimitBurst = 1;
-      environment = {
-        inherit (package) PYTHONPATH;
-      };
-      serviceConfig = {
-        ExecStart = "${lib.getExe package} ${cfg.stateDir}/supybot.cfg";
-        PIDFile = "/run/supybot.pid";
-        User = "supybot";
-        Group = "supybot";
-        UMask = "0007";
-        Restart = "on-abort";
-
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateMounts = true;
-        PrivateTmp = true;
-        ProtectControlGroups = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-        ];
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        RemoveIPC = true;
-        ProtectHostname = true;
-        CapabilityBoundingSet = "";
-        ProtectSystem = "full";
-      }
-      // optionalAttrs isStateDirVar {
-        StateDirectory = "supybot";
-        ProtectSystem = "strict";
-      }
-      // optionalAttrs (!isStateDirHome) {
-        ProtectHome = true;
-      };
-    };
-
-    systemd.tmpfiles.rules = [
-      "d '${cfg.stateDir}'              0700 supybot supybot - -"
-      "d '${cfg.stateDir}/backup'       0750 supybot supybot - -"
-      "d '${cfg.stateDir}/conf'         0750 supybot supybot - -"
-      "d '${cfg.stateDir}/data'         0750 supybot supybot - -"
-      "d '${cfg.stateDir}/plugins'      0750 supybot supybot - -"
-      "d '${cfg.stateDir}/logs'         0750 supybot supybot - -"
-      "d '${cfg.stateDir}/logs/plugins' 0750 supybot supybot - -"
-      "d '${cfg.stateDir}/tmp'          0750 supybot supybot - -"
-      "d '${cfg.stateDir}/web'          0750 supybot supybot - -"
-      "L '${cfg.stateDir}/supybot.cfg'  -    -       -       - ${cfg.configFile}"
-    ]
-    ++ (flip mapAttrsToList cfg.plugins (
-      name: dest: "L+ '${cfg.stateDir}/plugins/${name}' - - - - ${dest}"
-    ));
-
-  };
-}
diff --git a/nixos/tests/limnoria.nix b/nixos/tests/limnoria.nix
index 8c0f4d3ca9c2..768c172c4b3a 100644
--- a/nixos/tests/limnoria.nix
+++ b/nixos/tests/limnoria.nix
@@ -2,10 +2,12 @@
   name = "limnoria";
 
   containers.machine = {
-    services.supybot = {
+    services.limnoria = {
       enable = true;
-      stateDir = "/var/lib/limnoria";
-      configFile = builtins.toFile "limnoria.cfg" ''
+      extraArgs = {
+        debug = true;
+      };
+      initialConfigFile = builtins.toFile "limnoria.cfg" ''
         supybot.directories.backup: /var/lib/limnoria/backup
         supybot.directories.conf: /var/lib/limnoria/conf
         supybot.directories.data: /var/lib/limnoria/data
@@ -26,11 +28,11 @@
   };
 
   testScript = ''
-    machine.wait_for_unit("supybot.service")
+    machine.wait_for_unit("limnoria.service")
     machine.wait_until_succeeds(
-        "journalctl -eu supybot | grep 'Join to #test on localhost synced'"
+        "journalctl -eu limnoria.service | grep 'Join to #test on localhost synced'"
     )
 
-    machine.log(machine.succeed("systemd-analyze security supybot.service | grep -v ✓"))
+    machine.log(machine.succeed("systemd-analyze security limnoria.service | grep -v ✓"))
   '';
 }
