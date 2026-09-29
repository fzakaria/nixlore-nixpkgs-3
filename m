From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/vernissage: init
Date: Tue, 29 Sep 2026 16:27:22 +0000
Message-ID: <568316.patch.e98a7c003c58@nixpkgs.nixlore.dev>
In-Reply-To: <568316@nixpkgs.nixlore.dev>
References: <568316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568316/commits/e98a7c003c58a0c5b2073f976003408153a6d554
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/vernissage.nix  | 440 ++++++++++++++++++
 3 files changed, 443 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/vernissage.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 23ec363b99c3..2f6d0a3d0015 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -215,6 +215,8 @@
 
 - [bulwark](https://github.com/bulwarkmail/webmail), a modern, self-hosted webmail client for Stalwart Mail Server. Available as [services.bulwark](#opt-services.bulwark.enable).
 
+- [vernissage](https://joinvernissage.org/), an application that enables users to share their photographs with others.  Available as [services.vernissage.api](#opt-services.vernissage.api.enable), [services.vernissage.web](#opt-services.vernissage.web.enable) and [services.vernissage.push](#opt-services.vernissage.push.enable).
+
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
 - [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f8cd9a19b488..6554d1384401 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1892,6 +1892,7 @@
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/tuliprox.nix
   ./services/web-apps/umami.nix
+  ./services/web-apps/vernissage.nix
   ./services/web-apps/vikunja.nix
   ./services/web-apps/wakapi.nix
   ./services/web-apps/wanderer.nix
diff --git a/nixos/modules/services/web-apps/vernissage.nix b/nixos/modules/services/web-apps/vernissage.nix
new file mode 100644
index 000000000000..405c56f0de56
--- /dev/null
+++ b/nixos/modules/services/web-apps/vernissage.nix
@@ -0,0 +1,440 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  inherit (lib)
+    concatStringsSep
+    getExe
+    hasAttr
+    isAttrs
+    mapAttrs'
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    nameValuePair
+    removePrefix
+    ;
+
+  inherit (lib.types)
+    either
+    enum
+    listOf
+    nullOr
+    path
+    port
+    str
+    submodule
+    ;
+
+  cfgApi = config.services.vernissage.api;
+  cfgWeb = config.services.vernissage.web;
+  cfgPush = config.services.vernissage.push;
+
+  dataDir = "/var/lib/vernissage";
+
+  format = pkgs.formats.json { };
+
+  # Remove null values & secrets
+  filterConfig = lib.converge (
+    lib.filterAttrsRecursive (k: v: v != null && (!isAttrs v || (isAttrs v && !(hasAttr "_secret" v))))
+  );
+
+  secret = submodule {
+    options = {
+      _secret = mkOption {
+        type = path;
+        description = ''
+          Path to a file containing the secret.
+        '';
+      };
+    };
+  };
+
+  loadCredentialsIntoEnv =
+    credentials:
+    lib.concatMapAttrsStringSep "\n" (
+      name: _: ''export ${name}="$(systemd-creds cat ${name})"''
+    ) credentials;
+  loadCredentials = credentials: lib.mapAttrsToList (name: path: "${name}:${path}") credentials;
+
+  merge_level =
+    parent_name: value:
+    mapAttrs' (child_name: child_value: nameValuePair "${parent_name}_${child_name}" child_value) value;
+  flatten =
+    attrs:
+    lib.concatMapAttrs (
+      name: value: if isAttrs value then flatten (merge_level name value) else { ${name} = value; }
+    ) attrs;
+
+  vernissage_server_credentials = mapAttrs' (name: value: nameValuePair name value._secret) (
+    lib.filterAttrs (n: v: isAttrs v && hasAttr "_secret" v) cfgApi.settings
+  );
+  vernissage_server_credentials_systemd = lib.mapAttrsRecursive (path: _: {
+    _secret = "/run/credentials/vernissage-server.service/${concatStringsSep "_" path}";
+  }) vernissage_server_credentials;
+  vernissage_push_credentials = {
+    VPUSH_KEY = cfgPush.vpushKeyFile;
+  };
+in
+{
+  options.services.vernissage = {
+    api = {
+      enable = mkEnableOption "Whether to enable the Vernissage API server.";
+      package = mkPackageOption pkgs "vernissage-server" { };
+
+      hostname = mkOption {
+        type = str;
+        default = "::";
+        description = "Hostname the API listens on.";
+      };
+      port = mkOption {
+        type = port;
+        default = 8080;
+        apply = toString;
+        description = "Port the API listens on.";
+      };
+      logLevel = mkOption {
+        type = enum [
+          "trace"
+          "debug"
+          "info"
+          "notice"
+          "warning"
+          "error"
+          "critical"
+        ];
+        default = "notice";
+        description = "API log level.";
+      };
+
+      settings = mkOption {
+        type = submodule {
+          freeformType = format.type;
+
+          options = {
+            baseAddress = mkOption {
+              type = str;
+              description = "Public base URL of the instance. Important for federation and links.";
+            };
+            connectionString = mkOption {
+              type = either str secret;
+              default = "/var/lib/vernissage/vernissage.db";
+              description = "SQLite file path or PostgreSQL connection string.";
+            };
+            queueUrl = mkOption {
+              type = nullOr (either str secret);
+              example = "redis://127.0.0.1:6379";
+              description = "Redis connection string used for queues and cache.";
+            };
+            s3Address = mkOption {
+              type = nullOr str;
+              description = "Base URL of S3-compatible storage.";
+            };
+            s3Region = mkOption {
+              type = nullOr str;
+              description = "AWS region. When set, AWS S3 settings take precedence over custom S3 address handling.";
+            };
+            s3Bucket = mkOption {
+              type = nullOr str;
+              description = "S3 bucket name for uploaded media.";
+            };
+            s3AccessKeyId = mkOption {
+              type = nullOr (either str secret);
+              example = ''
+                {
+                    _secret = /run/keys/vernissage-s3-id;
+                }
+              '';
+              description = "S3 bucket access key id.";
+            };
+            s3SecretAccessKey = mkOption {
+              type = nullOr (either str secret);
+              example = ''
+                {
+                    _secret = /run/keys/vernissage-s3-secret;
+                }
+              '';
+              description = "S3 bucket secret access key.";
+            };
+          };
+        };
+        description = ''
+          Vernissage API configuration. Refer to [upstream documentation](https://github.com/VernissageApp/VernissageServer/#configuration) for more information.
+          You can specify secret values in this configuration by setting `somevalue._secret = "/path/to/file"` instead of setting `somevalue` directly.
+        '';
+      };
+    };
+
+    web = {
+      enable = mkEnableOption "Whether to enable the Vernissage web frontend.";
+      package = mkPackageOption pkgs "vernissage-web" { };
+
+      port = mkOption {
+        type = port;
+        default = 4200;
+        description = "Port the web frontend listens on.";
+      };
+
+      settings = mkOption {
+        type = submodule {
+          freeformType = format.type;
+
+          options = {
+            cspImg = mkOption {
+              type = nullOr str;
+              example = "https://s3.eu-central-1.amazonaws.com";
+              description = "Extends the `Content-Security-Policy` header for remote image loading.";
+            };
+            allowedHosts = mkOption {
+              type = listOf str;
+              example = [
+                "yourdomain.photos"
+                "*.otherdomain.social"
+              ];
+              description = "Specify allowed hosts for SSRF protection.";
+            };
+          };
+        };
+        description = ''
+          Vernissage web frontend configuration. Refer to [upstream documentation](https://github.com/VernissageApp/VernissageWeb/#security-headers] for more information.
+        '';
+      };
+    };
+
+    push = {
+      enable = mkEnableOption "Whether to enable the Vernissage push services.";
+      package = mkPackageOption pkgs "vernissage-push" { };
+
+      vpushKeyFile = mkOption {
+        type = path;
+        description = ''
+          Path to a file containing the VPUSH key.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkMerge [
+    (mkIf cfgApi.enable {
+      assertions = [
+        {
+          assertion =
+            (
+              cfgApi.settings.s3Address != null
+              && cfgApi.settings.s3Bucket != null
+              && cfgApi.settings.s3AccessKeyId != null
+              && cfgApi.settings.s3SecretAccessKey != null
+            )
+            || (
+              cfgApi.settings.s3Address == null
+              && cfgApi.settings.s3Bucket == null
+              && cfgApi.settings.s3AccessKeyId == null
+              && cfgApi.settings.s3SecretAccessKey == null
+            );
+          message = ''
+            <option>services.vernissage.api.settings.s3Address</option>, <option>services.vernissage.api.settings.s3Bucket</option>, <option>services.vernissage.api.settings.s3AccessKeyIdFile</option> and <option>services.vernissage.api.settings.s3SecretAccessKeyFile</option> must all be set, as soon as one of them is set.
+          '';
+        }
+      ];
+
+      systemd.services.vernissage-server = {
+        description = "Vernissage API service";
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "network-online.target"
+        ];
+        wants = [
+          "network-online.target"
+        ];
+
+        preStart = ''
+          # Generate config including secret values.
+          ${utils.genJqSecretsReplacementSnippet {
+            vernissage = lib.recursiveUpdate (filterConfig cfgApi.settings) vernissage_server_credentials_systemd;
+          } "/run/vernissage/appsettings.json"}
+
+          # Setup symlinks
+          ln -sTf /run/vernissage/appsettings.json ${dataDir}/appsettings.json
+          ln -sTf ${cfgApi.package}/Resources ${dataDir}/Resources
+
+          # Setup dirs
+          mkdir -p ${dataDir}/Public/storage ${dataDir}/Temp
+        '';
+
+        serviceConfig = {
+          ExecStart = "${getExe cfgApi.package} serve --env production --hostname ${cfgApi.hostname} --port ${cfgApi.port}";
+          DynamicUser = true;
+
+          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          BindReadOnlyPaths = [
+            "/nix/store"
+          ];
+          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+          DevicePolicy = "closed";
+          LoadCredential = loadCredentials (flatten vernissage_server_credentials);
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          PrivateDevices = true;
+          PrivateUsers = false; # Incompatible with CAP_NET_BIND_SERVICE
+          PrivateMounts = true;
+          PrivateTmp = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectControlGroups = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RuntimeDirectory = "vernissage";
+          StateDirectory = "vernissage";
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+          ];
+          WorkingDirectory = dataDir;
+        };
+
+        environment.LOG_LEVEL = cfgApi.logLevel;
+      };
+    })
+    (mkIf cfgWeb.enable {
+      systemd.services.vernissage-web = {
+        description = "Vernissage Web service";
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "network-online.target"
+        ];
+        wants = [
+          "network-online.target"
+        ];
+
+        serviceConfig = {
+          ExecStart = getExe cfgWeb.package;
+          DynamicUser = true;
+
+          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          BindReadOnlyPaths = [
+            "/nix/store"
+          ];
+          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+          DevicePolicy = "closed";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = false; # Does not work with node
+          PrivateDevices = true;
+          PrivateUsers = false; # Incompatible with CAP_NET_BIND_SERVICE
+          PrivateMounts = true;
+          PrivateTmp = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectControlGroups = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
+        };
+
+        environment = {
+          PORT = toString cfgWeb.port;
+          VERNISSAGE_CSP_IMG = cfgWeb.settings.cspImg;
+          VERNISSAGE_ALLOWED_HOSTS = concatStringsSep "," cfgWeb.settings.allowedHosts;
+        };
+      };
+    })
+    (mkIf (cfgApi.enable && cfgWeb.enable) {
+      services.vernissage.web.settings.allowedHosts = [
+        (removePrefix "https://" (removePrefix "http://" cfgApi.settings.baseAddress))
+      ];
+    })
+    (mkIf (cfgApi.enable && cfgWeb.enable && cfgApi.settings.s3Address != null) {
+      services.vernissage.web.settings.cspImg = cfgApi.settings.s3Address;
+    })
+    (mkIf cfgPush.enable {
+      systemd.services.vernissage-push = {
+        description = "Vernissage Push service";
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "network-online.target"
+        ];
+        wants = [
+          "network-online.target"
+        ];
+
+        script = ''
+          ${loadCredentialsIntoEnv vernissage_push_credentials}
+
+          ${getExe cfgPush.package}
+        '';
+
+        serviceConfig = {
+          DynamicUser = true;
+
+          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          BindReadOnlyPaths = [
+            "/nix/store"
+          ];
+          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+          DevicePolicy = "closed";
+          LoadCredential = loadCredentials (flatten vernissage_push_credentials);
+          LockPersonality = true;
+          MemoryDenyWriteExecute = false; # Does not work with node
+          PrivateDevices = true;
+          PrivateUsers = false; # Incompatible with CAP_NET_BIND_SERVICE
+          PrivateMounts = true;
+          PrivateTmp = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectControlGroups = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
+        };
+      };
+    })
+  ];
+
+  meta.maintainers = with lib.maintainers; [ Cameo007 ];
+}
