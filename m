From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fail2ban-dashboard: Add service module
Date: Thu, 31 Jul 2025 08:49:33 +0000
Message-ID: <429780.patch.9a28f661b36b@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/9a28f661b36b6950a1a7bb7c900880d2a3f0d447
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084933.iUDQT7HA8UUZtc0aEJHsYra2U4QYfB6mA1Fy7EpCHGk@z>

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/security/fail2ban-dashboard.nix  | 194 ++++++++++++++++++
 2 files changed, 195 insertions(+)
 create mode 100644 nixos/modules/services/security/fail2ban-dashboard.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..d8cd1cd5961d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1594,6 +1594,7 @@
   ./services/security/endlessh-go.nix
   ./services/security/endlessh.nix
   ./services/security/esdm.nix
+  ./services/security/fail2ban-dashboard.nix
   ./services/security/fail2ban.nix
   ./services/security/falco.nix
   ./services/security/fprintd.nix
diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
new file mode 100644
index 000000000000..f1d6b457968c
--- /dev/null
+++ b/nixos/modules/services/security/fail2ban-dashboard.nix
@@ -0,0 +1,194 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.fail2ban-dashboard;
+  settingsFormat = pkgs.formats.toml { };
+in
+
+{
+  options = {
+    services.fail2ban-dashboard = {
+      enable = lib.mkEnableOption "fail2ban-dashboard";
+
+      package = lib.mkPackageOption pkgs "fail2ban-dashboard" { };
+
+      authPasswordFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Path to a file containing the password used for HTTP basic
+          authentication.
+
+          This is preferred over setting
+          `services.fail2ban-dashboard.settings.auth-password` directly,
+          since that would leave the password world-readable in the Nix
+          store.
+        '';
+      };
+
+      settings = lib.mkOption {
+        default = { };
+        description = ''
+          Configuration for fail2ban-dashboard, written to a TOML
+          configuration file. Refer to the upstream documentation for the
+          available options:
+          <https://github.com/webishdev/fail2ban-dashboard#configuration-file>.
+        '';
+        example = {
+          address = ":5000";
+          metrics = true;
+        };
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+
+          options = {
+            address = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1:3000";
+              example = ":5000";
+              description = "Address to serve the dashboard on.";
+            };
+
+            auth-user = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              example = "admin";
+              description = ''
+                Username for HTTP basic authentication. Leave empty to
+                disable basic authentication.
+              '';
+            };
+
+            metrics = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = "Whether to expose a Prometheus metrics endpoint.";
+            };
+
+            metrics-address = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1:9100";
+              description = "Address to expose the metrics endpoint on.";
+            };
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.services.fail2ban.enable;
+        message = ''
+          fail2ban-dashboard cannot function without fail2ban.
+        '';
+      }
+    ];
+
+    services.fail2ban-dashboard.settings = {
+      socket = lib.mkDefault config.services.fail2ban.daemonSettings.Definition.socket;
+      cache-dir = lib.mkDefault "/var/cache/fail2ban-dashboard";
+    };
+
+    systemd.services.fail2ban-dashboard = {
+      description = "Web dashboard for fail2ban";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "fail2ban.socket" ];
+      requires = [
+        "network.target"
+        "fail2ban.socket"
+      ];
+
+      partOf = lib.optional config.networking.firewall.enable "firewall.service";
+
+      serviceConfig = {
+        Restart = "always";
+        ExecStart =
+          let
+            args = lib.cli.toGNUCommandLineShell { } {
+              port = cfg.port;
+              cache-dir = "/var/cache/fail2ban-dashboard";
+              socket = config.services.fail2ban.daemonSettings.Definition.socket;
+            };
+          in
+          "${lib.getExe cfg.package} ${args}";
+
+        ExecStartPre =
+          let
+            authPasswordPlaceholder = "@AUTH_PASSWORD@";
+            configFile = settingsFormat.generate "fail2ban-dashboard-config.toml" (
+              if cfg.authPasswordFile != null then
+                cfg.settings // { auth-password = authPasswordPlaceholder; }
+              else
+                cfg.settings
+            );
+          in
+          [
+            "${lib.getExe' pkgs.coreutils "install"} -m 0600 '${configFile}' /run/fail2ban-dashboard/config.toml"
+          ]
+          ++ lib.optional (cfg.authPasswordFile != null) (
+            "${lib.getExe pkgs.replace-secret} '${authPasswordPlaceholder}' \${CREDENTIALS_DIRECTORY}/auth-password /run/fail2ban-dashboard/config.toml"
+          );
+
+        LoadCredential = lib.optional (
+          cfg.authPasswordFile != null
+        ) "auth-password:${cfg.authPasswordFile}";
+
+        DynamicUser = true;
+        User = "fail2ban-dashboard";
+        SupplementaryGroups = [ "fail2ban" ];
+
+        UMask = "0077";
+        CacheDirectory = "fail2ban-dashboard";
+        CacheDirectoryMode = "0700";
+        RuntimeDirectory = "fail2ban-dashboard";
+        RuntimeDirectoryMode = "0700";
+        WorkingDirectory = "/run/fail2ban-dashboard";
+
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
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
+        ProtectProc = "noaccess";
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
+        SocketBindDeny = "any";
+        SocketBindAllow =
+          let
+            portOf = addr: lib.head (builtins.match "^.*:([0-9]+)$" addr);
+          in
+          [ "tcp:${portOf cfg.settings.address}" ]
+          ++ lib.optional cfg.settings.metrics "tcp:${portOf cfg.settings.metrics-address}";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    matthiasbeyer
+  ];
+}
