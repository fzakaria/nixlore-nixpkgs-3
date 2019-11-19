From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/geoipupdate: Init the module
Date: Tue, 19 Nov 2019 16:35:03 +0000
Message-ID: <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
In-Reply-To: <73767@nixpkgs.nixlore.dev>
References: <73767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73767/commits/1e4bd712662c7ebaf3a15c9bc2dd30142e8cf553
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/misc/geoipupdate.nix | 87 +++++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 nixos/modules/services/misc/geoipupdate.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 914f9a878b0c..2cc007a6295f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -426,6 +426,7 @@
   ./services/misc/fstrim.nix
   ./services/misc/gammu-smsd.nix
   ./services/misc/geoip-updater.nix
+  ./services/misc/geoipupdate.nix
   ./services/misc/gitea.nix
   #./services/misc/gitit.nix
   ./services/misc/gitlab.nix
diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
new file mode 100644
index 000000000000..7fc682e5479f
--- /dev/null
+++ b/nixos/modules/services/misc/geoipupdate.nix
@@ -0,0 +1,87 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.geoipupdate;
+  configFile = pkgs.writeText "geoipupdate.conf" ''
+    AccountID ${cfg.accountID}
+    LicenseKey ${cfg.licenseKey}
+    EditionIDs ${concatStringsSep " " cfg.editionIDs}
+    ${concatStringsSep "\n" (mapAttrsToList (k: v: "${k} ${v}") cfg.extraConfig)}
+  '';
+in {
+  options.services.geoipupdate = with types; {
+    enable = mkEnableOption "the automated GeoIP updater";
+
+    accountID = mkOption {
+      description = "Account ID of your MaxMind account (or 0 for free GeoLite DBs)";
+      type = str;
+      default = "0";
+    };
+
+    licenseKey = mkOption {
+      description = "License key of your MaxMind account (or 000000000000 for free GeoLite DBs)";
+      type = str;
+      default = "000000000000";
+    };
+
+    editionIDs = mkOption {
+      description = "Edition IDs to update";
+      type = listOf str;
+      default = [ "GeoLite2-Country" "GeoLite2-City" ];
+    };
+
+    extraConfig = mkOption {
+      description = "Extra configuration to append to the configuration file";
+      type = attrsOf str;
+      default = {};
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.geoipupdate = {
+      description = "MaxMind GeoIP updater";
+      after = [ "networking.target" ];
+      wantedBy = [ "multi-user.target" ];
+      startAt = "weekly";
+
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${pkgs.geoipupdate}/bin/geoipupdate -d /var/lib/GeoIP -f ${configFile}";
+
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        StateDirectory = "GeoIP";
+        StateDirectoryMode = "0755";
+
+        User = "geoipupdate";
+
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+
+        LockPersonality = true;
+        RestrictRealtime = true;
+        PrivateMounts = true;
+        PrivateUsers = true;
+        MemoryDenyWriteExecute = true;
+        SystemCallFilter = "@basic-io @file-system @network-io @system-service";
+        SystemCallArchitectures = "native";
+        RestrictAddressFamilies = "AF_INET AF_INET6";
+      };
+    };
+
+    systemd.timers.geoipupdate.timerConfig.RandomizedDelaySec = "1h";
+
+    users.users.geoipupdate = {
+      description = "Geoipupdate service user";
+      isSystemUser = true;
+    };
+  };
+
+  meta.maintainers = with maintainers; [ das_j ];
+}
