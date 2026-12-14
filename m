From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zigbee2mqtt: support multiple instances
Date: Mon, 14 Dec 2026 15:10:03 +0000
Message-ID: <602356.patch.d4e666f740bd@nixpkgs.nixlore.dev>
In-Reply-To: <602356@nixpkgs.nixlore.dev>
References: <602356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602356/commits/d4e666f740bde8aff82c9615b29a0ef328426a6c
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode Muse Ember 1.1 Free
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 .../services/home-automation/zigbee2mqtt.nix  | 452 +++++++++++++++---
 nixos/tests/zigbee2mqtt.nix                   |  73 ++-
 3 files changed, 448 insertions(+), 79 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..b4d0fc212f19 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -50,6 +50,8 @@
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
+- `services.zigbee2mqtt` now supports multiple instances through [](#opt-services.zigbee2mqtt.instances). Set `services.zigbee2mqtt.instances.garage.enable = true;` to run an additional instance. Each additional instance runs as a `zigbee2mqtt-<name>` service with its own `/var/lib/zigbee2mqtt-<name>` data directory and user account. Top-level options are deprecated and configure the `default` instance. The `default` instance keeps the `zigbee2mqtt` service name, the `/var/lib/zigbee2mqtt` data directory, and the `zigbee2mqtt` user.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/services/home-automation/zigbee2mqtt.nix b/nixos/modules/services/home-automation/zigbee2mqtt.nix
index 5fe8b3a68db7..50955af65d1b 100644
--- a/nixos/modules/services/home-automation/zigbee2mqtt.nix
+++ b/nixos/modules/services/home-automation/zigbee2mqtt.nix
@@ -8,89 +8,141 @@ let
   cfg = config.services.zigbee2mqtt;
 
   format = pkgs.formats.yaml { };
-  configFile = format.generate "zigbee2mqtt.yaml" cfg.settings;
 
-in
-{
-  meta.maintainers = with lib.maintainers; [ hexa ];
+  # The instance named "default" keeps the historical names, so that
+  # existing setups (whether they use the top-level options or
+  # migrate to `instances.default`) keep the same systemd unit.
+  unitName = name: if name == "default" then "zigbee2mqtt" else "zigbee2mqtt-${name}";
 
-  imports = [
-    (lib.mkRemovedOptionModule [
-      "services"
-      "zigbee2mqtt"
-      "config"
-    ] "The option services.zigbee2mqtt.config was renamed to services.zigbee2mqtt.settings.")
-  ];
+  defaultDataDir =
+    name: if name == "default" then "/var/lib/zigbee2mqtt" else "/var/lib/zigbee2mqtt-${name}";
 
-  options.services.zigbee2mqtt = {
-    enable = lib.mkEnableOption "zigbee2mqtt service";
+  defaultAccountName = name: if name == "default" then "zigbee2mqtt" else "zigbee2mqtt-${name}";
 
-    package = lib.mkPackageOption pkgs "zigbee2mqtt" { };
+  # Instance names end up in unit names, user names and data directory paths.
+  # Keep them free of characters that would need escaping there.
+  validInstanceName = name: builtins.match "[a-zA-Z0-9]([a-zA-Z0-9_-]*[a-zA-Z0-9])?" name != null;
 
-    dataDir = lib.mkOption {
-      description = "Zigbee2mqtt data directory";
-      default = "/var/lib/zigbee2mqtt";
-      type = lib.types.path;
-    };
+  normalizePathString = path: if path == "/" then path else lib.removeSuffix "/" path;
 
-    settings = lib.mkOption {
-      type = format.type;
-      default = { };
-      example = lib.literalExpression ''
-        {
-          homeassistant.enabled = config.services.home-assistant.enable;
-          permit_join = true;
-          serial = {
-            port = "/dev/ttyACM1";
-          };
-        }
-      '';
-      description = ''
-        Your {file}`configuration.yaml` as a Nix attribute set.
-        Check the [documentation](https://www.zigbee2mqtt.io/information/configuration.html)
-        for possible options.
-      '';
-    };
-  };
+  dataDirStringOf = instance: normalizePathString (toString instance.dataDir);
+
+  instanceModule =
+    { name, ... }:
+    {
+      options = {
+        enable = lib.mkEnableOption "zigbee2mqtt instance";
+
+        package = lib.mkPackageOption pkgs "zigbee2mqtt" { };
+
+        dataDir = lib.mkOption {
+          description = ''
+            Zigbee2mqtt data directory for the instance.
+
+            Outside `/var/lib`, the default user account creates the directory as its home directory.
+            Outside `/var/lib`, create the directory yourself before you set a custom user.
+          '';
+          default = defaultDataDir name;
+          type = lib.types.path;
+        };
+
+        user = lib.mkOption {
+          type = lib.types.str;
+          default = defaultAccountName name;
+          description = ''
+            User account for the instance.
 
-  config = lib.mkIf (cfg.enable) {
+            Leave the default to let the module create the account.
+            Define a custom user in {option}`users.users.<name>` before you set the option.
+          '';
+        };
 
-    # preset config values
-    services.zigbee2mqtt.settings = {
-      homeassistant.enabled = lib.mkDefault config.services.home-assistant.enable;
-      permit_join = lib.mkDefault false;
-      mqtt = {
-        base_topic = lib.mkDefault "zigbee2mqtt";
-        server = lib.mkDefault "mqtt://localhost:1883";
+        group = lib.mkOption {
+          type = lib.types.str;
+          default = defaultAccountName name;
+          description = ''
+            Group for the instance.
+
+            Leave the default to let the module create the group.
+            Define a custom group in {option}`users.groups.<name>` before you set the option.
+          '';
+        };
+
+        settings = lib.mkOption {
+          type = format.type;
+          default = { };
+          example = lib.literalExpression ''
+            {
+              homeassistant.enabled = config.services.home-assistant.enable;
+              permit_join = true;
+              serial = {
+                port = "/dev/ttyACM1";
+              };
+            }
+          '';
+          description = ''
+            Your {file}`configuration.yaml` as a Nix attribute set.
+            Check the [zigbee2mqtt configuration documentation](https://www.zigbee2mqtt.io/information/configuration.html)
+            for possible options.
+          '';
+        };
+      };
+
+      # preset config values
+      config.settings = {
+        homeassistant.enabled = lib.mkDefault config.services.home-assistant.enable;
+        permit_join = lib.mkDefault false;
+        mqtt = {
+          base_topic = lib.mkDefault "zigbee2mqtt";
+          server = lib.mkDefault "mqtt://localhost:1883";
+        };
+        serial.port = lib.mkDefault "/dev/ttyACM0";
+        # reference device/group configuration, that is kept in a separate file
+        # to prevent it being overwritten in the units ExecStartPre script
+        devices = lib.mkDefault "devices.yaml";
+        groups = lib.mkDefault "groups.yaml";
       };
-      serial.port = lib.mkDefault "/dev/ttyACM0";
-      # reference device/group configuration, that is kept in a separate file
-      # to prevent it being overwritten in the units ExecStartPre script
-      devices = lib.mkDefault "devices.yaml";
-      groups = lib.mkDefault "groups.yaml";
     };
 
-    systemd.services.zigbee2mqtt = {
-      description = "Zigbee2mqtt Service";
+  mkService =
+    name: instance:
+    let
+      configFile = format.generate "${unitName name}.yaml" instance.settings;
+      serialPort =
+        let
+          port = instance.settings.serial.port or null;
+        in
+        if lib.isString port then port else null;
+      dataDirString = dataDirStringOf instance;
+      inStateDir = lib.hasPrefix "/var/lib/" dataDirString;
+      # Escape single quotes in the data directory path for the
+      # single-quoted argument in ExecStartPre below.
+      escapedDataDir = lib.replaceStrings [ "'" ] [ "'\\''" ] (toString instance.dataDir);
+    in
+    lib.nameValuePair (unitName name) {
+      description = "Zigbee2mqtt Service${lib.optionalString (name != "default") " (${name})"}";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      environment.ZIGBEE2MQTT_DATA = cfg.dataDir;
+      environment.ZIGBEE2MQTT_DATA = instance.dataDir;
       serviceConfig = {
-        ExecStartPre = "${lib.getExe' pkgs.coreutils "cp"} --no-preserve=mode ${configFile} '${cfg.dataDir}/configuration.yaml'";
-        ExecStart = "${cfg.package}/bin/zigbee2mqtt";
-        User = "zigbee2mqtt";
-        Group = "zigbee2mqtt";
-        WorkingDirectory = cfg.dataDir;
-        StateDirectory = "zigbee2mqtt";
-        StateDirectoryMode = "0700";
+        ExecStartPre = "${lib.getExe' pkgs.coreutils "cp"} --no-preserve=mode ${configFile} '${escapedDataDir}/configuration.yaml'";
+        ExecStart = "${instance.package}/bin/zigbee2mqtt";
+        User = instance.user;
+        Group = instance.group;
+        WorkingDirectory = instance.dataDir;
+        # Only data directories below /var/lib can be created by systemd.
+        # For data directories elsewhere, the directory is created as the
+        # home directory of the instance's default user account (when this
+        # module creates it), or must be created by the user themselves
+        # when using a custom existing user.
+        StateDirectory = lib.mkIf inStateDir (lib.removePrefix "/var/lib/" dataDirString);
+        StateDirectoryMode = lib.mkIf inStateDir "0700";
         Restart = "on-failure";
         RestartSec = 10;
 
         # Hardening
         CapabilityBoundingSet = "";
-        DeviceAllow = lib.optionals (lib.hasPrefix "/" cfg.settings.serial.port) [
-          cfg.settings.serial.port
-        ];
+        DeviceAllow = lib.optionals (serialPort != null && lib.hasPrefix "/" serialPort) [ serialPort ];
         DevicePolicy = "closed";
         LockPersonality = true;
         MemoryDenyWriteExecute = false;
@@ -108,7 +160,7 @@ in
         ProtectProc = "invisible";
         ProcSubset = "pid";
         ProtectSystem = "strict";
-        ReadWritePaths = cfg.dataDir;
+        ReadWritePaths = instance.dataDir;
         RemoveIPC = true;
         RestrictAddressFamilies = [
           "AF_INET"
@@ -132,13 +184,271 @@ in
       };
     };
 
-    users.users.zigbee2mqtt = {
-      home = cfg.dataDir;
-      createHome = true;
-      group = "zigbee2mqtt";
-      uid = config.ids.uids.zigbee2mqtt;
+  enabledInstances = lib.filterAttrs (_: instance: instance.enable) cfg.instances;
+
+  duplicateValues =
+    getValue:
+    let
+      byValue = lib.groupBy (
+        instance:
+        let
+          value = getValue instance;
+        in
+        if value == null || lib.isAttrs value || lib.isList value then "" else toString value
+      ) (lib.attrValues enabledInstances);
+    in
+    lib.filter (value: value != "" && builtins.length byValue.${value} > 1) (lib.attrNames byValue);
+
+  duplicatedSerialPorts = duplicateValues (instance: instance.settings.serial.port or null);
+  duplicatedBaseTopics = duplicateValues (instance: instance.settings.mqtt.base_topic or null);
+  duplicatedDataDirs = duplicateValues (instance: dataDirStringOf instance);
+
+  legacyOptionsUsed =
+    cfg.enable
+    || cfg.settings != { }
+    || normalizePathString (toString cfg.dataDir) != "/var/lib/zigbee2mqtt"
+    || (cfg.package.drvPath or "") != (pkgs.zigbee2mqtt.drvPath or "");
+
+  legacySettings =
+    let
+      wrapLeaves =
+        value: if lib.isAttrs value then lib.mapAttrs (_: wrapLeaves) value else lib.mkOverride 900 value;
+    in
+    wrapLeaves cfg.settings;
+
+in
+{
+  meta.maintainers = with lib.maintainers; [ hexa ];
+
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "zigbee2mqtt"
+      "config"
+    ] "The option services.zigbee2mqtt.config was renamed to services.zigbee2mqtt.settings.")
+  ];
+
+  options.services.zigbee2mqtt = {
+    enable = lib.mkEnableOption "zigbee2mqtt service" // {
+      description = ''
+        Whether to enable zigbee2mqtt service.
+
+        Deprecated. Use {option}`services.zigbee2mqtt.instances.default.enable`.
+        The top-level option configures the `default` instance.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "zigbee2mqtt" {
+      extraDescription = ''
+        Deprecated. Use {option}`services.zigbee2mqtt.instances.default.package`.
+        The top-level option configures the `default` instance.
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      description = ''
+        Zigbee2mqtt data directory.
+
+        Deprecated. Use {option}`services.zigbee2mqtt.instances.default.dataDir`.
+        The top-level option configures the `default` instance.
+      '';
+      default = "/var/lib/zigbee2mqtt";
+      type = lib.types.path;
+    };
+
+    settings = lib.mkOption {
+      type = format.type;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          homeassistant.enabled = config.services.home-assistant.enable;
+          permit_join = true;
+          serial = {
+            port = "/dev/ttyACM1";
+          };
+        }
+      '';
+      description = ''
+        Your {file}`configuration.yaml` as a Nix attribute set.
+        Check the [zigbee2mqtt configuration documentation](https://www.zigbee2mqtt.io/information/configuration.html)
+        for possible options.
+
+        Deprecated. Use {option}`services.zigbee2mqtt.instances.default.settings`.
+        The top-level option configures the `default` instance.
+      '';
+    };
+
+    instances = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.submodule instanceModule);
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
+        Attribute set of zigbee2mqtt instances.
+        Each enabled instance runs as a separate systemd service.
+        Each enabled instance uses a separate data directory and user account.
+
+        The `default` instance runs as the `zigbee2mqtt` service.
+        The `default` instance uses `/var/lib/zigbee2mqtt` and the `zigbee2mqtt` user and group by default.
+        Every other instance runs as `zigbee2mqtt-<name>` by default.
+        Every other instance uses `/var/lib/zigbee2mqtt-<name>` and the `zigbee2mqtt-<name>` user and group by default.
+
+        Top-level options are deprecated.
+        Top-level options (`enable`, `package`, `dataDir`, `settings`) configure the `default` instance.
+        Set `instances.default` options to override top-level options.
+      '';
+    };
+  };
+
+  config = {
+    # Backwards compatibility: the top-level options configure the
+    # "default" instance. They are aliased at priority 900: stronger than
+    # the per-instance preset defaults (mkDefault, priority 1000) and the
+    # instance option defaults (1500), but weaker than an explicitly set
+    # `instances.default` option (priority 100).
+    services.zigbee2mqtt.instances.default = lib.mkIf legacyOptionsUsed {
+      enable = lib.mkOverride 900 cfg.enable;
+      package = lib.mkOverride 900 cfg.package;
+      dataDir = lib.mkOverride 900 cfg.dataDir;
+      settings = legacySettings;
     };
 
-    users.groups.zigbee2mqtt.gid = config.ids.gids.zigbee2mqtt;
+    warnings = lib.optional legacyOptionsUsed ''
+      Top-level zigbee2mqtt options (enable, package, dataDir, settings) are deprecated.
+      Top-level options configure the "default" instance.
+      Use services.zigbee2mqtt.instances.<name> instead.
+    '';
+
+    assertions =
+      lib.mapAttrsToList (name: _instance: {
+        assertion = validInstanceName name;
+        message = ''
+          services.zigbee2mqtt.instances.${name}: instance names consist of letters, digits, `-` and `_`.
+          Instance names start and end with a letter or digit.
+        '';
+      }) cfg.instances
+      ++ lib.flatten (
+        lib.mapAttrsToList (name: instance: [
+          {
+            assertion = instance.user == defaultAccountName name || config ? users.users.${instance.user};
+            message = ''
+              services.zigbee2mqtt.instances.${name}.user is set to "${instance.user}".
+              Define users.users.${instance.user}, or use the default user "${defaultAccountName name}".
+            '';
+          }
+          {
+            assertion = instance.group == defaultAccountName name || config ? users.groups.${instance.group};
+            message = ''
+              services.zigbee2mqtt.instances.${name}.group is set to "${instance.group}".
+              Define users.groups.${instance.group}, or use the default group "${defaultAccountName name}".
+            '';
+          }
+          {
+            # User and group names are limited to 31 characters. With a
+            # custom user and group this does not apply to the instance
+            # name, which is then only used in unit and path names.
+            assertion =
+              (instance.user != defaultAccountName name && instance.group != defaultAccountName name)
+              || builtins.stringLength (defaultAccountName name) <= 31;
+            message = ''
+              services.zigbee2mqtt.instances.${name}: the default user/group name
+              "${defaultAccountName name}" is longer than 31 characters.
+              Shorten the instance name to at most 19 characters.
+              Or set custom user and group options.
+            '';
+          }
+          {
+            assertion =
+              let
+                dataDir = dataDirStringOf instance;
+              in
+              dataDir != "/" && dataDir != "/var/lib" && !(lib.elem ".." (lib.splitString "/" dataDir));
+            message = ''
+              services.zigbee2mqtt.instances.${name}.dataDir "${toString instance.dataDir}" is invalid.
+              Set a dedicated data directory.
+              Do not set the data directory to "/" or "/var/lib".
+              Do not use ".." components in the data directory path.
+            '';
+          }
+        ]) enabledInstances
+      )
+      ++ [
+        {
+          assertion = duplicatedDataDirs == [ ];
+          message = ''
+            services.zigbee2mqtt: multiple instances use the same dataDir (${lib.concatStringsSep ", " duplicatedDataDirs}).
+            Give each instance a separate data directory.
+          '';
+        }
+        {
+          assertion = duplicatedSerialPorts == [ ];
+          message = ''
+            services.zigbee2mqtt: multiple instances use the serial port ${lib.concatStringsSep ", " duplicatedSerialPorts}.
+            Set a distinct serial port for each instance.
+          '';
+        }
+        {
+          assertion = duplicatedBaseTopics == [ ];
+          message = ''
+            services.zigbee2mqtt: multiple instances use the MQTT base_topic ${lib.concatStringsSep ", " duplicatedBaseTopics}.
+            Set a distinct MQTT base_topic for each instance.
+          '';
+        }
+      ];
+
+    systemd.services = lib.mapAttrs' mkService enabledInstances;
+
+    users.users =
+      lib.mapAttrs'
+        (
+          name: instance:
+          lib.nameValuePair instance.user (
+            {
+              home = instance.dataDir;
+              createHome = true;
+              group = instance.group;
+            }
+            // lib.optionalAttrs (name == "default") {
+              uid = config.ids.uids.zigbee2mqtt;
+            }
+            // lib.optionalAttrs (name != "default") {
+              isSystemUser = true;
+            }
+          )
+        )
+        (
+          lib.filterAttrs (
+            name: instance:
+            instance.user == defaultAccountName name && builtins.stringLength instance.user <= 31
+          ) enabledInstances
+        );
+
+    users.groups =
+      lib.mapAttrs'
+        (
+          name: instance:
+          lib.nameValuePair instance.group (
+            lib.optionalAttrs (name == "default") {
+              gid = config.ids.gids.zigbee2mqtt;
+            }
+          )
+        )
+        (
+          lib.filterAttrs (
+            name: instance:
+            instance.group == defaultAccountName name && builtins.stringLength instance.group <= 31
+          ) enabledInstances
+        );
   };
 }
diff --git a/nixos/tests/zigbee2mqtt.nix b/nixos/tests/zigbee2mqtt.nix
index a9e9ff458029..af7cbcc991d1 100644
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
+    # Keep the port distinct from the preset default (/dev/ttyACM0).
+    # Matching the preset would let the test pass with broken forwarding.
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
