From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/grokmirror: init
Date: Thu, 31 Dec 2026 01:03:11 +0000
Message-ID: <609662.patch.172e900a0894@nixpkgs.nixlore.dev>
In-Reply-To: <609662@nixpkgs.nixlore.dev>
References: <609662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609662/commits/172e900a08944b33017cc4c67a9215c518434e0c
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/grokmirror.nix    | 290 ++++++++++++++++++
 3 files changed, 293 insertions(+)
 create mode 100644 nixos/modules/services/misc/grokmirror.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 5cc895c79330..adccf9f135ea 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -32,6 +32,8 @@
 
 - [openGym](https://github.com/DuarteSantos8/openGym), a self-hosted workout tracker with a web app for logging gym routines and workouts. Available as [services.opengym](#opt-services.opengym.enable).
 
+- [Grokmirror](https://github.com/mricon/grokmirror), a framework for efficiently mirroring collections of Git repositories. Available as [services.grokmirror](#opt-services.grokmirror.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cec0b41d2ca9..ba44ac8e8b9a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -943,6 +943,7 @@
   ./services/misc/gpsd.nix
   ./services/misc/graphical-desktop.nix
   ./services/misc/greenclip.nix
+  ./services/misc/grokmirror.nix
   ./services/misc/guix
   ./services/misc/headphones.nix
   ./services/misc/heisenbridge.nix
diff --git a/nixos/modules/services/misc/grokmirror.nix b/nixos/modules/services/misc/grokmirror.nix
new file mode 100644
index 000000000000..4441ff3b9625
--- /dev/null
+++ b/nixos/modules/services/misc/grokmirror.nix
@@ -0,0 +1,290 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.grokmirror;
+  inherit (utils.systemdUtils.unitOptions) unitOption;
+
+  iniAtom =
+    with lib.types;
+    oneOf [
+      bool
+      int
+      str
+      path
+      package
+    ];
+  iniValue = with lib.types; either iniAtom (listOf iniAtom);
+
+  formatIniValue =
+    value:
+    if lib.isList value then
+      lib.concatStringsSep "\n\t" (map formatIniValue value)
+    else if lib.isBool value then
+      if value then "yes" else "no"
+    else
+      toString value;
+
+  toINI = lib.generators.toINI {
+    mkKeyValue = name: value: "${name} = ${formatIniValue value}";
+  };
+
+  configFile =
+    name: instance:
+    let
+      withDefaults = lib.recursiveUpdate {
+        pull.refresh = 900;
+        fsck.statusfile = "${instance.stateDir}/fsck.status.js";
+      } instance.settings;
+      settings = lib.recursiveUpdate withDefaults {
+        core.toplevel = instance.stateDir;
+      };
+    in
+    pkgs.writeText "grokmirror-${lib.strings.sanitizeDerivationName name}.conf" (toINI settings);
+
+  commonServiceConfig = instance: {
+    User = cfg.user;
+    Group = cfg.group;
+    WorkingDirectory = instance.stateDir;
+    EnvironmentFile = instance.environmentFiles;
+    BindPaths = [ instance.stateDir ];
+    PrivateTmp = true;
+    NoNewPrivileges = true;
+    ProtectSystem = "strict";
+    ProtectHome = "tmpfs";
+    ProtectKernelTunables = true;
+    ProtectKernelModules = true;
+    ProtectControlGroups = true;
+    RestrictAddressFamilies = [
+      "AF_UNIX"
+      "AF_INET"
+      "AF_INET6"
+    ];
+    RestrictRealtime = true;
+    RestrictSUIDSGID = true;
+  };
+in
+{
+  options.services.grokmirror = {
+    enable = lib.mkEnableOption "Grokmirror repository replication";
+
+    package = lib.mkPackageOption pkgs "grokmirror" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "grokmirror";
+      description = "User account under which Grokmirror runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "grokmirror";
+      description = "Group under which Grokmirror runs.";
+    };
+
+    instances = lib.mkOption {
+      default = { };
+      description = "Grokmirror replica instances.";
+      example = lib.literalExpression ''
+        {
+          kernel = {
+            settings = {
+              remote = {
+                site = "https://git.kernel.org";
+                manifest = "https://git.kernel.org/manifest.js.gz";
+              };
+              pull.include = [ "/pub/scm/linux/kernel/git/torvalds/linux.git" ];
+            };
+          };
+        }
+      '';
+      type = lib.types.attrsOf (
+        lib.types.submodule (
+          { name, ... }:
+          {
+            options = {
+              stateDir = lib.mkOption {
+                type = lib.types.externalPath;
+                default = "/var/lib/grokmirror/${name}";
+                defaultText = lib.literalExpression "/var/lib/grokmirror/\${name}";
+                description = "Directory in which this instance stores its repositories and metadata.";
+              };
+
+              environmentFiles = lib.mkOption {
+                type = lib.types.listOf lib.types.externalPath;
+                default = [ ];
+                example = [ "/run/secrets/grokmirror-environment" ];
+                description = ''
+                  Environment files loaded by this instance's services.
+                  These can be used to set {env}`NETRC` to a file containing
+                  credentials without placing them in the Nix store.
+                '';
+              };
+
+              settings = lib.mkOption {
+                type = lib.types.attrsOf (lib.types.attrsOf iniValue);
+                default = { };
+                description = ''
+                  Grokmirror INI settings. Booleans are written as `yes` and `no`,
+                  and lists are written as multiline values. See the upstream
+                  [example configuration](https://github.com/mricon/grokmirror/blob/master/grokmirror.conf)
+                  for all available settings.
+
+                  `core.toplevel` is managed through `stateDir`. The pull refresh
+                  interval defaults to 900 seconds, and the fsck status file
+                  defaults to a file inside `stateDir`.
+                '';
+              };
+
+              pull.extraArgs = lib.mkOption {
+                type = lib.types.listOf lib.types.str;
+                default = [ ];
+                description = "Extra command-line arguments passed to `grok-pull`.";
+              };
+
+              fsck = {
+                enable = lib.mkEnableOption "periodic repository maintenance with `grok-fsck`" // {
+                  default = true;
+                  example = false;
+                };
+
+                extraArgs = lib.mkOption {
+                  type = lib.types.listOf lib.types.str;
+                  default = [ ];
+                  description = "Extra command-line arguments passed to `grok-fsck`.";
+                };
+
+                timerConfig = lib.mkOption {
+                  type = lib.types.attrsOf unitOption;
+                  default = {
+                    OnCalendar = "Sat 04:00";
+                    Persistent = true;
+                  };
+                  example = {
+                    OnCalendar = "weekly";
+                    RandomizedDelaySec = "1h";
+                  };
+                  description = "Systemd timer configuration for this instance's fsck service.";
+                };
+              };
+            };
+          }
+        )
+      );
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions =
+      lib.mapAttrsToList (name: instance: {
+        assertion = instance.settings ? remote && instance.settings.remote ? site;
+        message = "services.grokmirror.instances.${name}.settings.remote.site must be set.";
+      }) cfg.instances
+      ++ lib.mapAttrsToList (name: instance: {
+        assertion =
+          instance.settings ? remote
+          && (instance.settings.remote ? manifest || instance.settings.remote ? manifest_command);
+        message = ''
+          services.grokmirror.instances.${name} must set either
+          settings.remote.manifest or settings.remote.manifest_command.
+        '';
+      }) cfg.instances;
+
+    users.users = lib.optionalAttrs (cfg.user == "grokmirror") {
+      grokmirror = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = "/var/lib/grokmirror";
+        createHome = true;
+      };
+    };
+
+    users.groups = lib.optionalAttrs (cfg.group == "grokmirror") {
+      grokmirror = { };
+    };
+
+    systemd.tmpfiles.rules = lib.mapAttrsToList (
+      name: instance: "d ${instance.stateDir} 0750 ${cfg.user} ${cfg.group} - -"
+    ) cfg.instances;
+
+    systemd.services =
+      lib.mapAttrs' (
+        name: instance:
+        let
+          unitName = utils.escapeSystemdPath name;
+          instanceConfig = configFile name instance;
+        in
+        lib.nameValuePair "grok-pull@${unitName}" {
+          description = "Grokmirror pull service for ${name}";
+          documentation = [ "https://github.com/mricon/grokmirror" ];
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network-online.target" ];
+          wants = [ "network-online.target" ];
+          path = [
+            cfg.package
+            pkgs.git
+            pkgs.openssh
+          ];
+          serviceConfig = commonServiceConfig instance // {
+            ExecStart = utils.escapeSystemdExecArgs (
+              [
+                (lib.getExe' cfg.package "grok-pull")
+                "--continuous"
+                "--config"
+                instanceConfig
+              ]
+              ++ instance.pull.extraArgs
+            );
+            Restart = "on-failure";
+            RestartSec = 5;
+          };
+        }
+      ) cfg.instances
+      // lib.mapAttrs' (
+        name: instance:
+        let
+          unitName = utils.escapeSystemdPath name;
+          instanceConfig = configFile name instance;
+        in
+        lib.nameValuePair "grok-fsck@${unitName}" {
+          description = "Grokmirror fsck service for ${name}";
+          documentation = [ "https://github.com/mricon/grokmirror" ];
+          path = [
+            cfg.package
+            pkgs.git
+          ];
+          serviceConfig = commonServiceConfig instance // {
+            Type = "oneshot";
+            ExecStart = utils.escapeSystemdExecArgs (
+              [
+                (lib.getExe' cfg.package "grok-fsck")
+                "--config"
+                instanceConfig
+              ]
+              ++ instance.fsck.extraArgs
+            );
+            CPUSchedulingPolicy = "batch";
+          };
+        }
+      ) cfg.instances;
+
+    systemd.timers = lib.mapAttrs' (
+      name: instance:
+      lib.nameValuePair "grok-fsck@${utils.escapeSystemdPath name}" {
+        description = "Grokmirror fsck timer for ${name}";
+        wantedBy = [ "timers.target" ];
+        inherit (instance.fsck) timerConfig;
+      }
+    ) (lib.filterAttrs (_: instance: instance.fsck.enable) cfg.instances);
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    dmfrpro
+    maxmosk
+  ];
+}
