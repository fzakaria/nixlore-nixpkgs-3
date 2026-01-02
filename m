From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sub-store: init
Date: Fri, 02 Jan 2026 16:22:37 +0000
Message-ID: <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
In-Reply-To: <476275@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275/commits/5ff5e2c3947fc0ddc14d31c9ab23cec2ee1224ec
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/sub-store.nix | 168 ++++++++++++++++++
 2 files changed, 169 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/sub-store.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 984b82b90359..41084556494c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1903,6 +1903,7 @@
   ./services/web-apps/strfry.nix
   ./services/web-apps/strichliste.nix
   ./services/web-apps/stump.nix
+  ./services/web-apps/sub-store.nix
   ./services/web-apps/suwayomi-server.nix
   ./services/web-apps/szurubooru.nix
   ./services/web-apps/tabbyapi.nix
diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
new file mode 100644
index 000000000000..46b4a2ac6dfc
--- /dev/null
+++ b/nixos/modules/services/web-apps/sub-store.nix
@@ -0,0 +1,168 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.sub-store;
+  format = pkgs.formats.keyValue { };
+in
+{
+  meta.maintainers = with lib.maintainers; [ moraxyc ];
+
+  options.services.sub-store = {
+    enable = lib.mkEnableOption "sub-store service";
+
+    package = lib.mkPackageOption pkgs "sub-store" { };
+
+    frontendPackage = lib.mkPackageOption pkgs "sub-store-frontend" { nullable = true; };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "The host address to bind to.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "The backend API port.";
+    };
+
+    frontendPort = lib.mkOption {
+      type = lib.types.port;
+      default = 3001;
+      description = "The frontend port.";
+    };
+
+    mergeMode = lib.mkOption {
+      type = lib.types.bool;
+      description = ''
+        Whether to enable merge mode to serve the frontend and backend on a single port
+        defined by {option}`services.sub-store.port`.
+
+        When enabled:
+        - {option}`services.sub-store.settings.SUB_STORE_BACKEND_MERGE` is set to `true`.
+        - {env}`SUB_STORE_FRONTEND_BACKEND_PATH` must start with `/`.
+        - {option}`services.sub-store.frontendPort` is ignored as the backend handles frontend delivery.
+      '';
+      example = true;
+      default = false;
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      description = ''
+        Whether to open firewall ports for Sub-Store.
+
+        If {option}`services.sub-store.mergeMode` is enabled, only
+        {option}`services.sub-store.port` is opened. Otherwise, both
+        {option}`services.sub-store.port` and {option}`services.sub-store.frontendPort`
+        are opened.
+      '';
+      example = true;
+      default = false;
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.path;
+      description = ''
+        Path to an environment file loaded for the Sub-Store service.
+
+        This can be used to securely store tokens and secrets outside of the world-readable Nix store.
+
+        Example contents of the file:
+        SUB_STORE_FRONTEND_BACKEND_PATH=/random-path-for-security
+      '';
+      default = "/dev/null";
+      example = "/run/secrets/sub-store";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = format.type;
+      };
+      default = { };
+      description = ''
+        Environment variables passed to the Sub-Store service.
+
+        Since {env}`SUB_STORE_FRONTEND_BACKEND_PATH` or other variables may contain sensitive
+        information, it is highly recommended to provide them via
+        {option}`services.sub-store.environmentFile` to avoid leaking secrets into the
+        world-readable Nix store.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall (
+      [ cfg.port ] ++ lib.optional (!cfg.mergeMode) cfg.frontendPort
+    );
+    services.sub-store.settings =
+      lib.mapAttrs (_: v: lib.mkDefault v) {
+        SUB_STORE_FRONTEND_HOST = cfg.host;
+        SUB_STORE_FRONTEND_PORT = toString cfg.frontendPort;
+        SUB_STORE_BACKEND_API_HOST = cfg.host;
+        SUB_STORE_BACKEND_API_PORT = toString cfg.port;
+        SUB_STORE_BACKEND_MERGE = toString cfg.mergeMode;
+        SUB_STORE_DATA_BASE_PATH = "%S/sub-store";
+      }
+      // lib.optionalAttrs (cfg.frontendPackage != null) {
+        SUB_STORE_FRONTEND_PATH = "${cfg.frontendPackage}";
+      };
+    systemd.services.sub-store = {
+      description = "Sub-Store Service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      restartTriggers = [
+        cfg.package
+        cfg.environmentFile
+      ];
+      environment = cfg.settings;
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        Type = "simple";
+        Restart = "on-failure";
+        EnvironmentFile = [ cfg.environmentFile ];
+
+        DynamicUser = true;
+        StateDirectory = "sub-store";
+        StateDirectoryMode = "0700";
+        WorkingDirectory = "%S/sub-store";
+
+        # Security hardening
+        CapabilityBoundingSet = "";
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # Required for Node.js JIT
+        NoNewPrivileges = true;
+        PrivateDevices = true;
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
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [ "@system-service" ];
+        UMask = "0077";
+      };
+    };
+  };
+}
