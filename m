From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zigbee2mqtt: support multiple instances
Date: Mon, 14 Dec 2026 15:10:03 +0000
Message-ID: <602356.patch.19c5908740f7@nixpkgs.nixlore.dev>
In-Reply-To: <602356@nixpkgs.nixlore.dev>
References: <602356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602356/commits/19c5908740f7da0a47b085db4831496053ed1ea1
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 .../services/home-automation/zigbee2mqtt.nix  | 496 ++++++++++++++----
 nixos/tests/zigbee2mqtt.nix                   |  73 ++-
 3 files changed, 472 insertions(+), 99 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..e02df7857df8 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -50,6 +50,8 @@
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
+- `services.zigbee2mqtt` now supports multiple instances through [](#opt-services.zigbee2mqtt.instances). Every additional instance gets its own `zigbee2mqtt-<name>` service, data directory (`/var/lib/zigbee2mqtt-<name>`) and user account. The previous top-level options still work and configure the instance named `default` (which keeps the `zigbee2mqtt` service name, `/var/lib/zigbee2mqtt` data directory and `zigbee2mqtt` user), but are deprecated.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/services/home-automation/zigbee2mqtt.nix b/nixos/modules/services/home-automation/zigbee2mqtt.nix
index 5fe8b3a68db7..bb68217e7a0a 100644
--- a/nixos/modules/services/home-automation/zigbee2mqtt.nix
+++ b/nixos/modules/services/home-automation/zigbee2mqtt.nix
@@ -5,11 +5,7 @@
   ...
 }:
 let
-  cfg = config.services.zigbee2mqtt;
-
-  format = pkgs.formats.yaml { };
-  configFile = format.generate "zigbee2mqtt.yaml" cfg.settings;
-
+  defaultAccountName = name: if name == "default" then "zigbee2mqtt" else "zigbee2mqtt-${name}";
 in
 {
   meta.maintainers = with lib.maintainers; [ hexa ];
@@ -23,18 +19,35 @@ in
   ];
 
   options.services.zigbee2mqtt = {
-    enable = lib.mkEnableOption "zigbee2mqtt service";
+    enable = lib.mkEnableOption "zigbee2mqtt service" // {
+      description = ''
+        Whether to enable zigbee2mqtt service.
 
-    package = lib.mkPackageOption pkgs "zigbee2mqtt" { };
+        Deprecated: use {option}`services.zigbee2mqtt.instances.default.enable` instead.
+        This top-level option still configures the instance named `default`.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "zigbee2mqtt" {
+      extraDescription = ''
+        Deprecated: use {option}`services.zigbee2mqtt.instances.default.package` instead.
+        This top-level option still configures the instance named `default`.
+      '';
+    };
 
     dataDir = lib.mkOption {
-      description = "Zigbee2mqtt data directory";
+      description = ''
+        Zigbee2mqtt data directory.
+
+        Deprecated: use {option}`services.zigbee2mqtt.instances.default.dataDir` instead.
+        This top-level option still configures the instance named `default`.
+      '';
       default = "/var/lib/zigbee2mqtt";
       type = lib.types.path;
     };
 
     settings = lib.mkOption {
-      type = format.type;
+      type = (pkgs.formats.yaml { }).type;
       default = { };
       example = lib.literalExpression ''
         {
@@ -49,96 +62,397 @@ in
         Your {file}`configuration.yaml` as a Nix attribute set.
         Check the [documentation](https://www.zigbee2mqtt.io/information/configuration.html)
         for possible options.
+
+        Deprecated: use {option}`services.zigbee2mqtt.instances.default.settings` instead.
+        This top-level option still configures the instance named `default`.
+      '';
+    };
+
+    instances = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.submodule (
+          { name, ... }:
+          let
+            format = pkgs.formats.yaml { };
+          in
+          {
+            options = {
+              enable = lib.mkEnableOption "zigbee2mqtt instance";
+
+              package = lib.mkPackageOption pkgs "zigbee2mqtt" { };
+
+              dataDir = lib.mkOption {
+                description = ''
+                  Zigbee2mqtt data directory of this instance.
+
+                  If this is outside `/var/lib`, no systemd state directory is
+                  created for it: with the default user account the directory
+                  is created as that user's home directory, and with a custom
+                  user it must be created by the user themselves.
+                '';
+                default = if name == "default" then "/var/lib/zigbee2mqtt" else "/var/lib/zigbee2mqtt-${name}";
+                type = lib.types.path;
+              };
+
+              user = lib.mkOption {
+                type = lib.types.str;
+                default = defaultAccountName name;
+                description = ''
+                  User account under which this instance runs.
+
+                  This module only creates the account when left at its default.
+                  A custom user must already exist, for example through
+                  {option}`users.users.<name>`.
+                '';
+              };
+
+              group = lib.mkOption {
+                type = lib.types.str;
+                default = defaultAccountName name;
+                description = ''
+                  Group under which this instance runs.
+
+                  This module only creates the group when left at its default.
+                  A custom group must already exist, for example through
+                  {option}`users.groups.<name>`.
+                '';
+              };
+
+              settings = lib.mkOption {
+                type = format.type;
+                default = { };
+                example = lib.literalExpression ''
+                  {
+                    homeassistant.enabled = config.services.home-assistant.enable;
+                    permit_join = true;
+                    serial = {
+                      port = "/dev/ttyACM1";
+                    };
+                  }
+                '';
+                description = ''
+                  Your {file}`configuration.yaml` as a Nix attribute set.
+                  Check the [documentation](https://www.zigbee2mqtt.io/information/configuration.html)
+                  for possible options.
+                '';
+              };
+            };
+
+            # preset config values
+            config.settings = {
+              homeassistant.enabled = lib.mkDefault config.services.home-assistant.enable;
+              permit_join = lib.mkDefault false;
+              mqtt = {
+                base_topic = lib.mkDefault "zigbee2mqtt";
+                server = lib.mkDefault "mqtt://localhost:1883";
+              };
+              serial.port = lib.mkDefault "/dev/ttyACM0";
+              # reference device/group configuration, that is kept in a separate file
+              # to prevent it being overwritten in the units ExecStartPre script
+              devices = lib.mkDefault "devices.yaml";
+              groups = lib.mkDefault "groups.yaml";
+            };
+          }
+        )
+      );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          first = {
+            enable = true;
+            settings.serial.port = "/dev/ttyACM0";
+          };
+          second = {
+            enable = true;
+            settings.mqtt.base_topic = "zigbee2mqtt-second";
+            settings.serial.port = "/dev/ttyACM1";
+          };
+        }
+      '';
+      description = ''
+        Attribute set of zigbee2mqtt instances. Each enabled instance runs
+        as its own systemd service, with its own data directory and user
+        account.
+
+        The instance named `default` keeps the historical names: it runs
+        as the `zigbee2mqtt` service, uses `/var/lib/zigbee2mqtt` and the
+        `zigbee2mqtt` user/group by default. Every other instance runs as
+        `zigbee2mqtt-<name>`, uses `/var/lib/zigbee2mqtt-<name>` and the
+        `zigbee2mqtt-<name>` user/group by default.
+
+        The top-level options (`enable`, `package`, `dataDir` and
+        `settings`) are deprecated: they configure the instance named
+        `default`, with lower precedence than explicitly setting the
+        corresponding `instances.default` options.
       '';
     };
   };
 
-  config = lib.mkIf (cfg.enable) {
+  config =
+    let
+      cfg = config.services.zigbee2mqtt;
+
+      # Instance names end up in unit names, user names and data directory paths.
+      # Keep them free of characters that would need escaping there.
+      validInstanceName = name: builtins.match "[a-zA-Z0-9]([a-zA-Z0-9_-]*[a-zA-Z0-9])?" name != null;
+
+      normalizePathString = path: if path == "/" then path else lib.removeSuffix "/" path;
+
+      dataDirStringOf = instance: normalizePathString (toString instance.dataDir);
+
+      enabledInstances = lib.filterAttrs (_: instance: instance.enable) cfg.instances;
+
+      # The instance named "default" keeps the historical names, so that
+      # existing setups (whether they use the top-level options or
+      # migrate to `instances.default`) keep the same systemd unit.
+      mkService =
+        name: instance:
+        let
+          format = pkgs.formats.yaml { };
+          unitName = if name == "default" then "zigbee2mqtt" else "zigbee2mqtt-${name}";
+          configFile = format.generate "${unitName}.yaml" instance.settings;
+          serialPort =
+            let
+              port = instance.settings.serial.port or null;
+            in
+            if lib.isString port then port else null;
+          dataDirString = dataDirStringOf instance;
+          inStateDir = lib.hasPrefix "/var/lib/" dataDirString;
+          # Escape single quotes in the data directory path for the
+          # single-quoted argument in ExecStartPre below.
+          escapedDataDir = lib.replaceStrings [ "'" ] [ "'\\''" ] (toString instance.dataDir);
+        in
+        lib.nameValuePair unitName {
+          description = "Zigbee2mqtt Service${lib.optionalString (name != "default") " (${name})"}";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network.target" ];
+          environment.ZIGBEE2MQTT_DATA = instance.dataDir;
+          serviceConfig = {
+            ExecStartPre = "${lib.getExe' pkgs.coreutils "cp"} --no-preserve=mode ${configFile} '${escapedDataDir}/configuration.yaml'";
+            ExecStart = "${instance.package}/bin/zigbee2mqtt";
+            User = instance.user;
+            Group = instance.group;
+            WorkingDirectory = instance.dataDir;
+            # Only data directories below /var/lib can be created by systemd.
+            # For data directories elsewhere, the directory is created as the
+            # home directory of the instance's default user account (when this
+            # module creates it), or must be created by the user themselves
+            # when using a custom existing user.
+            StateDirectory = lib.mkIf inStateDir (lib.removePrefix "/var/lib/" dataDirString);
+            StateDirectoryMode = lib.mkIf inStateDir "0700";
+            Restart = "on-failure";
+            RestartSec = 10;
+
+            # Hardening
+            CapabilityBoundingSet = "";
+            DeviceAllow = lib.optionals (serialPort != null && lib.hasPrefix "/" serialPort) [ serialPort ];
+            DevicePolicy = "closed";
+            LockPersonality = true;
+            MemoryDenyWriteExecute = false;
+            NoNewPrivileges = true;
+            PrivateDevices = false; # prevents access to /dev/serial, because it is set 0700 root:root
+            PrivateUsers = true;
+            PrivateTmp = true;
+            ProtectClock = true;
+            ProtectControlGroups = true;
+            ProtectHome = true;
+            ProtectHostname = true;
+            ProtectKernelModules = true;
+            ProtectKernelTunables = true;
+            ProtectProc = "invisible";
+            ProcSubset = "pid";
+            ProtectSystem = "strict";
+            ReadWritePaths = instance.dataDir;
+            RemoveIPC = true;
+            RestrictAddressFamilies = [
+              "AF_INET"
+              "AF_INET6"
+              "AF_NETLINK"
+              "AF_UNIX"
+            ];
+            RestrictNamespaces = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            SupplementaryGroups = [
+              "dialout"
+            ];
+            SystemCallArchitectures = "native";
+            SystemCallFilter = [
+              "@system-service @pkey"
+              "~@privileged @resources"
+              "@chown"
+            ];
+            UMask = "0077";
+          };
+        };
+
+      duplicateValues =
+        getValue:
+        let
+          byValue = lib.groupBy (
+            instance:
+            let
+              value = getValue instance;
+            in
+            if value == null || lib.isAttrs value || lib.isList value then "" else toString value
+          ) (lib.attrValues enabledInstances);
+        in
+        lib.filter (value: value != "" && builtins.length byValue.${value} > 1) (lib.attrNames byValue);
 
-    # preset config values
-    services.zigbee2mqtt.settings = {
-      homeassistant.enabled = lib.mkDefault config.services.home-assistant.enable;
-      permit_join = lib.mkDefault false;
-      mqtt = {
-        base_topic = lib.mkDefault "zigbee2mqtt";
-        server = lib.mkDefault "mqtt://localhost:1883";
+      duplicatedSerialPorts = duplicateValues (instance: instance.settings.serial.port or null);
+      duplicatedBaseTopics = duplicateValues (instance: instance.settings.mqtt.base_topic or null);
+      duplicatedDataDirs = duplicateValues (instance: dataDirStringOf instance);
+
+      legacyOptionsUsed =
+        cfg.enable
+        || cfg.settings != { }
+        || normalizePathString (toString cfg.dataDir) != "/var/lib/zigbee2mqtt"
+        || (cfg.package.drvPath or "") != (pkgs.zigbee2mqtt.drvPath or "");
+
+      legacySettings =
+        let
+          wrapLeaves =
+            value: if lib.isAttrs value then lib.mapAttrs (_: wrapLeaves) value else lib.mkOverride 900 value;
+        in
+        wrapLeaves cfg.settings;
+    in
+    {
+      # Backwards compatibility: the top-level options configure the
+      # "default" instance. They are aliased at priority 900: stronger
+      # than the per-instance preset defaults (mkDefault, priority 1000)
+      # and the instance option defaults (1500), but weaker than an
+      # explicitly set `instances.default` option (priority 100).
+      services.zigbee2mqtt.instances.default = lib.mkIf legacyOptionsUsed {
+        enable = lib.mkOverride 900 cfg.enable;
+        package = lib.mkOverride 900 cfg.package;
+        dataDir = lib.mkOverride 900 cfg.dataDir;
+        settings = legacySettings;
       };
-      serial.port = lib.mkDefault "/dev/ttyACM0";
-      # reference device/group configuration, that is kept in a separate file
-      # to prevent it being overwritten in the units ExecStartPre script
-      devices = lib.mkDefault "devices.yaml";
-      groups = lib.mkDefault "groups.yaml";
-    };
 
-    systemd.services.zigbee2mqtt = {
-      description = "Zigbee2mqtt Service";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      environment.ZIGBEE2MQTT_DATA = cfg.dataDir;
-      serviceConfig = {
-        ExecStartPre = "${lib.getExe' pkgs.coreutils "cp"} --no-preserve=mode ${configFile} '${cfg.dataDir}/configuration.yaml'";
-        ExecStart = "${cfg.package}/bin/zigbee2mqtt";
-        User = "zigbee2mqtt";
-        Group = "zigbee2mqtt";
-        WorkingDirectory = cfg.dataDir;
-        StateDirectory = "zigbee2mqtt";
-        StateDirectoryMode = "0700";
-        Restart = "on-failure";
-        RestartSec = 10;
-
-        # Hardening
-        CapabilityBoundingSet = "";
-        DeviceAllow = lib.optionals (lib.hasPrefix "/" cfg.settings.serial.port) [
-          cfg.settings.serial.port
-        ];
-        DevicePolicy = "closed";
-        LockPersonality = true;
-        MemoryDenyWriteExecute = false;
-        NoNewPrivileges = true;
-        PrivateDevices = false; # prevents access to /dev/serial, because it is set 0700 root:root
-        PrivateUsers = true;
-        PrivateTmp = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        ProcSubset = "pid";
-        ProtectSystem = "strict";
-        ReadWritePaths = cfg.dataDir;
-        RemoveIPC = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_NETLINK"
-          "AF_UNIX"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SupplementaryGroups = [
-          "dialout"
-        ];
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service @pkey"
-          "~@privileged @resources"
-          "@chown"
+      warnings = lib.optional legacyOptionsUsed ''
+        The top-level services.zigbee2mqtt options (enable, package, dataDir, settings) are deprecated.
+        They configure the instance named "default"; use services.zigbee2mqtt.instances.<name> instead.
+      '';
+
+      assertions =
+        lib.mapAttrsToList (name: _instance: {
+          assertion = validInstanceName name;
+          message = ''
+            services.zigbee2mqtt.instances.${name}: instance names must start and end with a
+            letter or digit and may only contain letters, digits, '-' and '_'.
+          '';
+        }) cfg.instances
+        ++ lib.flatten (
+          lib.mapAttrsToList (name: instance: [
+            {
+              assertion = instance.user == defaultAccountName name || config ? users.users.${instance.user};
+              message = ''
+                services.zigbee2mqtt.instances.${name}.user is set to "${instance.user}", but that
+                user is not defined. Define users.users.${instance.user} yourself, or use the
+                default user "${defaultAccountName name}", which this module creates.
+              '';
+            }
+            {
+              assertion = instance.group == defaultAccountName name || config ? users.groups.${instance.group};
+              message = ''
+                services.zigbee2mqtt.instances.${name}.group is set to "${instance.group}", but that
+                group is not defined. Define users.groups.${instance.group} yourself, or use the
+                default group "${defaultAccountName name}", which this module creates.
+              '';
+            }
+            {
+              # User and group names are limited to 31 characters. With a
+              # custom user and group this does not apply to the instance
+              # name, which is then only used in unit and path names.
+              assertion =
+                (instance.user != defaultAccountName name && instance.group != defaultAccountName name)
+                || builtins.stringLength (defaultAccountName name) <= 31;
+              message = ''
+                services.zigbee2mqtt.instances.${name}: the default user/group name
+                "${defaultAccountName name}" is longer than 31 characters. Shorten the instance
+                name to at most 19 characters, or set both user and group to custom accounts.
+              '';
+            }
+            {
+              assertion =
+                let
+                  dataDir = dataDirStringOf instance;
+                in
+                dataDir != "/" && dataDir != "/var/lib" && !(lib.elem ".." (lib.splitString "/" dataDir));
+              message = ''
+                services.zigbee2mqtt.instances.${name}.dataDir "${toString instance.dataDir}" is not
+                usable: it must not be "/" or "/var/lib" itself and must not contain ".." path
+                components. Each instance needs its own dedicated data directory.
+              '';
+            }
+          ]) enabledInstances
+        )
+        ++ [
+          {
+            assertion = duplicatedDataDirs == [ ];
+            message = ''
+              services.zigbee2mqtt: multiple instances share the same dataDir
+              (${lib.concatStringsSep ", " duplicatedDataDirs}); each instance needs its own data directory.
+            '';
+          }
+          {
+            assertion = duplicatedSerialPorts == [ ];
+            message = ''
+              services.zigbee2mqtt: more than one instance uses the serial port
+              ${lib.concatStringsSep ", " duplicatedSerialPorts}; instances cannot share a coordinator.
+            '';
+          }
+          {
+            assertion = duplicatedBaseTopics == [ ];
+            message = ''
+              services.zigbee2mqtt: more than one instance uses the MQTT base_topic
+              ${lib.concatStringsSep ", " duplicatedBaseTopics}; instances must use distinct base topics.
+            '';
+          }
         ];
-        UMask = "0077";
-      };
-    };
 
-    users.users.zigbee2mqtt = {
-      home = cfg.dataDir;
-      createHome = true;
-      group = "zigbee2mqtt";
-      uid = config.ids.uids.zigbee2mqtt;
-    };
+      systemd.services = lib.mapAttrs' mkService enabledInstances;
 
-    users.groups.zigbee2mqtt.gid = config.ids.gids.zigbee2mqtt;
-  };
+      users.users =
+        lib.mapAttrs'
+          (
+            name: instance:
+            lib.nameValuePair instance.user (
+              {
+                home = instance.dataDir;
+                createHome = true;
+                group = instance.group;
+              }
+              // lib.optionalAttrs (name == "default") {
+                uid = config.ids.uids.zigbee2mqtt;
+              }
+              // lib.optionalAttrs (name != "default") {
+                isSystemUser = true;
+              }
+            )
+          )
+          (
+            lib.filterAttrs (
+              name: instance:
+              instance.user == defaultAccountName name && builtins.stringLength instance.user <= 31
+            ) enabledInstances
+          );
+
+      users.groups =
+        lib.mapAttrs'
+          (
+            name: instance:
+            lib.nameValuePair instance.group (
+              lib.optionalAttrs (name == "default") {
+                gid = config.ids.gids.zigbee2mqtt;
+              }
+            )
+          )
+          (
+            lib.filterAttrs (
+              name: instance:
+              instance.group == defaultAccountName name && builtins.stringLength instance.group <= 31
+            ) enabledInstances
+          );
+    };
 }
diff --git a/nixos/tests/zigbee2mqtt.nix b/nixos/tests/zigbee2mqtt.nix
index a9e9ff458029..90a8feaeef11 100644
--- a/nixos/tests/zigbee2mqtt.nix
+++ b/nixos/tests/zigbee2mqtt.nix
@@ -16,18 +16,75 @@
       };
     };
 
+    services.zigbee2mqtt.instances = {
+      first = {
+        enable = true;
+        settings.serial.port = "/dev/ttyACM0";
+      };
+      second = {
+        enable = true;
+        settings.mqtt.base_topic = "zigbee2mqtt-second";
+        settings.serial.port = "/dev/ttyACM1";
+      };
+    };
+
+    # the dummy serial devices are pseudo-terminals, which the device
+    # allowlist cannot refer to
+    systemd.services."zigbee2mqtt-first".serviceConfig.DevicePolicy = lib.mkForce "auto";
+    systemd.services."zigbee2mqtt-second".serviceConfig.DevicePolicy = lib.mkForce "auto";
+  };
+
+  # the deprecated top-level options must keep configuring a single
+  # "default" instance, with the historical unit name, data directory
+  # and user account, and with plain (non-mkForce) settings
+  containers.legacy = {
     services.zigbee2mqtt.enable = true;
+    # deliberately not the preset default (/dev/ttyACM0), so that this
+    # check fails if the top-level settings are not forwarded correctly
+    services.zigbee2mqtt.settings.serial.port = "/dev/ttyACM1";
 
     systemd.services.zigbee2mqtt.serviceConfig.DevicePolicy = lib.mkForce "auto";
   };
 
-  testScript = ''
-    machine.wait_for_unit("multi-user.target")
-    machine.wait_until_fails("systemctl status zigbee2mqtt.service")
-    machine.succeed(
-        "journalctl -eu zigbee2mqtt | grep 'No valid USB adapter found'"
-    )
+  testScript =
+    { nodes, ... }:
+    ''
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_until_fails("systemctl status zigbee2mqtt-first.service")
+      machine.wait_until_fails("systemctl status zigbee2mqtt-second.service")
+      machine.succeed(
+          "journalctl -eu zigbee2mqtt-first | grep 'No valid USB adapter found'"
+      )
+      machine.succeed(
+          "journalctl -eu zigbee2mqtt-second | grep 'No valid USB adapter found'"
+      )
+
+      # every instance keeps its own state directory, user and configuration
+      machine.succeed("test -d /var/lib/zigbee2mqtt-first && test -d /var/lib/zigbee2mqtt-second")
+      machine.succeed(
+          "grep -m1 '^  base_topic: zigbee2mqtt$' /var/lib/zigbee2mqtt-first/configuration.yaml"
+      )
+      machine.succeed(
+          "grep -m1 '^  base_topic: zigbee2mqtt-second$' /var/lib/zigbee2mqtt-second/configuration.yaml"
+      )
+      machine.succeed(
+          "[ \"$(stat -c %U /var/lib/zigbee2mqtt-first)\" = zigbee2mqtt-first ]"
+      )
+      machine.succeed(
+          "[ \"$(stat -c %U /var/lib/zigbee2mqtt-second)\" = zigbee2mqtt-second ]"
+      )
+
+      machine.log(machine.succeed("systemd-analyze security zigbee2mqtt-first.service"))
+      machine.log(machine.succeed("systemd-analyze security zigbee2mqtt-second.service"))
 
-    machine.log(machine.succeed("systemd-analyze security zigbee2mqtt.service"))
-  '';
+      legacy.wait_for_unit("multi-user.target")
+      legacy.wait_until_fails("systemctl status zigbee2mqtt.service")
+      legacy.succeed(
+          "journalctl -eu zigbee2mqtt | grep 'No valid USB adapter found'"
+      )
+      legacy.succeed("test -d /var/lib/zigbee2mqtt")
+      legacy.succeed("[ \"$(stat -c %U /var/lib/zigbee2mqtt)\" = zigbee2mqtt ]")
+      legacy.succeed("grep -q '^  port: /dev/ttyACM1$' /var/lib/zigbee2mqtt/configuration.yaml")
+      legacy.log(legacy.succeed("systemd-analyze security zigbee2mqtt.service"))
+    '';
 }
