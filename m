From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Fri, 04 Dec 2026 00:13:49 +0000
Message-ID: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
In-Reply-To: <597271@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271/commits/81d706a7b253a38ab7ec972e84faaa6fb99616c6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 .../services/matrix/lk-jwt-service.nix        | 107 ++++++++++++------
 nixos/tests/matrix/lk-jwt-service.nix         |  52 +++++++--
 3 files changed, 117 insertions(+), 44 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1bb7f22e75ae..3524b578868a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -106,6 +106,8 @@
 
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
 
+- `services.lk-jwt-service` was updated to accept environment variables using RFC42-style `services.lk-jwt-service.environment` for regular config and `services.lk-jwt-service.credentials` for secret files. Existing configurations will continue working and warn on the replaced options.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
index 6adc0465e9df..ad4aec2401d1 100644
--- a/nixos/modules/services/matrix/lk-jwt-service.nix
+++ b/nixos/modules/services/matrix/lk-jwt-service.nix
@@ -6,38 +6,79 @@
 }:
 let
   cfg = config.services.lk-jwt-service;
+
+  credentialsLoad = lib.filterAttrs (_: lib.hasPrefix "/") cfg.credentials;
+  credentialsImport = lib.filterAttrs (_: v: !(lib.hasPrefix "/" v)) cfg.credentials;
+
+  LoadCredential = lib.mapAttrsToList (name: value: "${name}:${value}") credentialsLoad;
+  ImportCredential = lib.attrValues credentialsImport;
+  credentialsEnvLoad = lib.mapAttrs (name: _value: "%d/${name}") credentialsLoad;
+  credentialsEnvImport = lib.mapAttrs (_name: value: "%d/${value}") credentialsImport;
 in
 {
-  meta.maintainers = [ lib.maintainers.quadradical ];
+  meta.maintainers = with lib.maintainers; [ rntpts ];
+
+  # TODO: drop for 27.11
+  imports = [
+    (lib.mkChangedOptionModule
+      [ "services" "lk-jwt-service" "port" ]
+      [ "services" "lk-jwt-service" "environment" "LIVEKIT_JWT_BIND" ]
+      (config: ":${toString config.services.lk-jwt-service.port}")
+    )
+    (lib.mkChangedOptionModule
+      [ "services" "lk-jwt-service" "keyFile" ]
+      [ "services" "lk-jwt-service" "credentials" "LIVEKIT_KEY_FILE" ]
+      (config: toString config.services.lk-jwt-service.keyFile)
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "lk-jwt-service" "livekitUrl" ]
+      [ "services" "lk-jwt-service" "environment" "LIVEKIT_URL" ]
+    )
+  ];
+
   options.services.lk-jwt-service = {
     enable = lib.mkEnableOption "lk-jwt-service";
+
     package = lib.mkPackageOption pkgs "lk-jwt-service" { };
 
-    livekitUrl = lib.mkOption {
-      type = lib.types.strMatching "^wss?://.*";
-      example = "wss://example.com/livekit/sfu";
+    environment = lib.mkOption {
+      type = lib.types.submodule { freeformType = lib.types.attrsOf lib.types.str; };
+      default = { };
       description = ''
-        The public websocket URL for livekit.
-        The proto needs to be either  `wss://` (recommended) or `ws://` (insecure).
+        Environment variables for configuring lk-jwt-service.
+        The values in this option will end up in the world-readable nix store. For secret values use the `_FILE` alternatives and specify them using `credentials` or use `environmentFile`.
+        Variables in `credentials` take precedence over ones here.
+
+        See <https://github.com/element-hq/lk-jwt-service/blob/main/docs/configuration.md> for available variables.
       '';
     };
 
-    keyFile = lib.mkOption {
-      type = lib.types.path;
+    credentials = lib.mkOption {
+      type = lib.types.submodule { freeformType = lib.types.attrsOf lib.types.str; };
+      default = { };
+      example = {
+        LIVEKIT_KEY_FILE = "lk-jwt-service.livekit-key";
+        LIVEKIT_AS_REGISTRATION_FILE = "/run/secrets/lk-jwt-service_as_registration";
+      };
       description = ''
-        Path to a file containing the credential mapping (`<keyname>: <secret>`) to access LiveKit.
+        Environment variables for configuring lk-jwt-service.
+        The values here will be interpreted as systemd credentials and passed through LoadCredential if they start with a '/' or ImportCredential otherwise, allowing for encrypted credentials.
+        Variables specified here take precedence over ones in `environment`.
 
-        Example:
-        `lk-jwt-service: f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE`
-
-        For more information, see <https://github.com/element-hq/lk-jwt-service#configuration>.
+        See <https://github.com/element-hq/lk-jwt-service/blob/main/docs/configuration.md> for available variables.
       '';
     };
 
-    port = lib.mkOption {
-      type = lib.types.port;
-      default = 8080;
-      description = "Port that lk-jwt-service should listen on.";
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf (lib.types.pathWith { inStore = false; });
+      default = [ ];
+      example = "/run/secrets/lk-jwt-service.env";
+      description = ''
+        Paths to files containing environment variables for lk-jwt-service. These files do not need to be accessible to the service user.
+        This can be used as an alternative to `credentials` to specify secret values or the load the entire configuration impurely.
+
+        See <https://github.com/element-hq/lk-jwt-service/blob/main/docs/configuration.md> for available variables.
+      '';
     };
   };
 
@@ -46,45 +87,47 @@ in
       description = "Minimal service to issue LiveKit JWTs for MatrixRTC";
       documentation = [ "https://github.com/element-hq/lk-jwt-service" ];
       wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
-      environment = {
-        LIVEKIT_URL = cfg.livekitUrl;
-        LIVEKIT_JWT_BIND = ":${toString cfg.port}";
-        LIVEKIT_KEY_FILE = "/run/credentials/lk-jwt-service.service/livekit-secrets";
-      };
+
+      environment = cfg.environment // credentialsEnvLoad // credentialsEnvImport;
 
       serviceConfig = {
-        LoadCredential = [ "livekit-secrets:${cfg.keyFile}" ];
         ExecStart = lib.getExe cfg.package;
+
+        inherit LoadCredential ImportCredential;
+        EnvironmentFile = cfg.environmentFiles;
+
+        Restart = "on-failure";
+        RestartSec = 5;
         DynamicUser = true;
+
+        CapabilityBoundingSet = "";
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateUsers = true;
         ProtectClock = true;
         ProtectControlGroups = true;
+        ProtectHome = true;
         ProtectHostname = true;
         ProtectKernelLogs = true;
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
-        PrivateDevices = true;
-        PrivateMounts = true;
-        PrivateUsers = true;
+        ProtectProc = "invisible";
         RestrictAddressFamilies = [
           "AF_INET"
           "AF_INET6"
+          "AF_UNIX"
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
-        ProtectHome = true;
         SystemCallArchitectures = "native";
         SystemCallFilter = [
           "@system-service"
           "~@privileged"
           "~@resources"
         ];
-        Restart = "on-failure";
-        RestartSec = 5;
-        UMask = "077";
+        UMask = "0077";
       };
     };
   };
diff --git a/nixos/tests/matrix/lk-jwt-service.nix b/nixos/tests/matrix/lk-jwt-service.nix
index 924b32025040..4d6f8414c7cd 100644
--- a/nixos/tests/matrix/lk-jwt-service.nix
+++ b/nixos/tests/matrix/lk-jwt-service.nix
@@ -5,21 +5,49 @@
 }:
 {
   name = "lk-jwt-service";
-  meta.maintainers = [ lib.maintainers.quadradical ];
+  meta.maintainers = with lib.maintainers; [ rntpts ];
 
-  nodes.machine = { config, ... }: {
-    services.lk-jwt-service = {
-      enable = true;
-      keyFile = pkgs.writers.writeYAML "keys.yaml" {
-        key = "f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE";
+  nodes.machine =
+    let
+      keyFileContent = builtins.toFile "lk-jwt-service-key" "f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE";
+
+      # minimal as config, just enough for this service to parse
+      appserviceConfig = builtins.toFile "lk-jwt-service.json" (
+        builtins.toJSON {
+          as_token = "<random token 1>";
+          hs_token = "<random token 2>";
+        }
+      );
+    in
+    { config, ... }: {
+      systemd.services.setupConfigFiles = {
+        requiredBy = [ "lk-jwt-service.service" ];
+        before = [ "lk-jwt-service.service" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          ExecStart = "${lib.getExe' pkgs.coreutils "cp"} ${keyFileContent} /etc/credstore/lk-jwt-service.key";
+          UMask = "0077"; # to test loading via credentials works
+        };
       };
-      livekitUrl = "wss://127.0.0.1:8100";
-      port = 8000;
-    };
-    systemd.services.lk-jwt-service.environment.LIVEKIT_FULL_ACCESS_HOMESERVERS = "*";
 
-    environment.systemPackages = [ config.services.lk-jwt-service.package ];
-  };
+      services.lk-jwt-service = {
+        enable = true;
+        environment = {
+          LIVEKIT_JWT_BIND = ":8000";
+          LIVEKIT_HS_SERVER_NAME = "matrix.example.org";
+          LIVEKIT_FULL_ACCESS_HOMESERVERS = "matrix.example.org";
+          LIVEKIT_URL = "wss://127.0.0.1:8100";
+          LIVEKIT_KEY = "lk-jwt-service";
+        };
+        credentials = {
+          LIVEKIT_SECRET_FROM_FILE = "lk-jwt-service.key";
+          LIVEKIT_AS_REGISTRATION_FILE = appserviceConfig;
+        };
+      };
+
+      environment.systemPackages = [ config.services.lk-jwt-service.package ];
+    };
 
   testScript = ''
     machine.wait_for_unit("lk-jwt-service.service")
