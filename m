From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] korrosync: init module
Date: Sun, 27 Sep 2026 20:34:50 +0000
Message-ID: <567635.patch.af648e839c2f@nixpkgs.nixlore.dev>
In-Reply-To: <567635@nixpkgs.nixlore.dev>
References: <567635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567635/commits/af648e839c2fe4028e1fc5007ec8a859fd49db96
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS module for the korrosync KOReader sync server, including
optional TLS termination and rate limiting, with systemd hardening.

Adapted from the module.nix contributed upstream by CrumblyLiquid at
szaffarano/korrosync#115.

Co-authored-by: CrumblyLiquid <crumblyliquid@gmail.com>
---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/misc/korrosync.nix | 164 ++++++++++++++++++++++
 2 files changed, 165 insertions(+)
 create mode 100644 nixos/modules/services/misc/korrosync.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fef459fe7e89..8751f8f51a87 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -932,6 +932,7 @@
   ./services/misc/jellyfin.nix
   ./services/misc/kiwix-serve.nix
   ./services/misc/klipper.nix
+  ./services/misc/korrosync.nix
   ./services/misc/languagetool.nix
   ./services/misc/leaps.nix
   ./services/misc/lifecycled.nix
diff --git a/nixos/modules/services/misc/korrosync.nix b/nixos/modules/services/misc/korrosync.nix
new file mode 100644
index 000000000000..e7b6366e84ce
--- /dev/null
+++ b/nixos/modules/services/misc/korrosync.nix
@@ -0,0 +1,164 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    mkOption
+    types
+    mkIf
+    mkEnableOption
+    mkPackageOption
+    ;
+  cfg = config.services.korrosync;
+in
+{
+  options = {
+    services.korrosync = {
+      enable = mkEnableOption "KOReader sync server for e-reader synchronisation";
+
+      package = mkPackageOption pkgs "korrosync" { };
+
+      address = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = "Address the server binds to.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 3000;
+        description = "Port the server listens on.";
+      };
+
+      tls = {
+        enable = mkEnableOption "built-in TLS/HTTPS via rustls";
+
+        certPath = mkOption {
+          type = types.path;
+          default = "/etc/korrosync/tls/cert.pem";
+          description = "Path to the TLS certificate file (PEM format).";
+        };
+
+        keyPath = mkOption {
+          type = types.path;
+          default = "/etc/korrosync/tls/key.pem";
+          description = "Path to the TLS private key file (PEM format).";
+        };
+      };
+
+      rateLimit = {
+        perSecond = mkOption {
+          type = types.ints.positive;
+          default = 2;
+          description = "Rate limit replenishment rate per second.";
+        };
+
+        burstSize = mkOption {
+          type = types.ints.positive;
+          default = 5;
+          description = "Maximum burst size before rate limiting kicks in.";
+        };
+      };
+
+      extraEnvironment = mkOption {
+        type = types.attrsOf types.str;
+        default = { };
+        description = "Extra environment variables passed to the service verbatim.";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to open the configured port in the firewall.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+
+    systemd.services.korrosync = {
+      description = "Korrosync - KOReader Sync Server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      environment = {
+        KORROSYNC_DB_PATH = "/var/lib/private/korrosync/data.redb";
+        KORROSYNC_SERVER_ADDRESS = "${cfg.address}:${toString cfg.port}";
+        KORROSYNC_RATE_LIMIT_PER_SECOND = toString cfg.rateLimit.perSecond;
+        KORROSYNC_RATE_LIMIT_BURST_SIZE = toString cfg.rateLimit.burstSize;
+      }
+      // lib.optionalAttrs cfg.tls.enable {
+        KORROSYNC_USE_TLS = "true";
+        KORROSYNC_CERT_PATH = toString cfg.tls.certPath;
+        KORROSYNC_KEY_PATH = toString cfg.tls.keyPath;
+      }
+      // cfg.extraEnvironment;
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe cfg.package} serve";
+        DynamicUser = true;
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        StateDirectory = "korrosync";
+
+        # Filesystem
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateMounts = true;
+        UMask = "0077";
+
+        # Kernel
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+
+        # Privileges
+        NoNewPrivileges = true;
+        CapabilityBoundingSet = if cfg.port < 1024 then "CAP_NET_BIND_SERVICE" else "";
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        RemoveIPC = true;
+        KeyringMode = "private";
+
+        # Devices
+        PrivateDevices = true;
+        DevicePolicy = "closed";
+
+        # Network
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        SocketBindAllow = "tcp:${toString cfg.port}";
+
+        # Syscalls
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        SystemCallArchitectures = "native";
+
+        # Other hardening
+        MemoryDenyWriteExecute = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ shymega ];
+}
