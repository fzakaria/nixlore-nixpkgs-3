From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] fail2ban-dashboard: Add service module
Date: Thu, 31 Jul 2025 08:49:34 +0000
Message-ID: <429780.patch.3cc674dbe05d@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/3cc674dbe05db35e461fa8172c07a896a7d3a71b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084934.C4RAfU7An2QonXRQ13icdwtxqsEw9qvqd1FXrdx42dg@z>

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/security/fail2ban-dashboard.nix  | 100 ++++++++++++++++++
 2 files changed, 101 insertions(+)
 create mode 100644 nixos/modules/services/security/fail2ban-dashboard.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e74de035e663..ca7a0932a0ab 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1559,6 +1559,7 @@
   ./services/security/endlessh-go.nix
   ./services/security/endlessh.nix
   ./services/security/esdm.nix
+  ./services/security/fail2ban-dashboard.nix
   ./services/security/fail2ban.nix
   ./services/security/fprintd.nix
   ./services/security/haveged.nix
diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
new file mode 100644
index 000000000000..1ba4b51367fc
--- /dev/null
+++ b/nixos/modules/services/security/fail2ban-dashboard.nix
@@ -0,0 +1,100 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.fail2ban-dashboard;
+in
+
+{
+  options = {
+    services.fail2ban-dashboard = {
+      enable = lib.mkEnableOption "fail2ban-dashboard";
+
+      package = lib.mkPackageOption pkgs "fail2ban-dashboard" { };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        description = "The port to listen on";
+        default = 3000;
+        example = 3001;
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
+    systemd.services.fail2ban-dashboard = {
+      description = "Web dashboard for fail2ban";
+      requires = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "fail2ban.socket" ];
+      requires = [ "fail2ban.socket" ];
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
+        DynamicUser = true;
+        User = "fail2ban-dashboard";
+        SupplementaryGroups = [ "fail2ban" ];
+
+        UMask = "0077";
+        CacheDirectory = "fail2ban-dashboard";
+        CacheDirectoryMode = "0700";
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
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    matthiasbeyer
+  ];
+}
