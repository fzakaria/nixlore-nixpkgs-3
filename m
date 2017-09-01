From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duplicityBackup module: init at v1.3.0
Date: Fri, 01 Sep 2017 14:34:18 +0000
Message-ID: <28850.patch.3756e4fe68e8@nixpkgs.nixlore.dev>
In-Reply-To: <28850@nixpkgs.nixlore.dev>
References: <28850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28850/commits/3756e4fe68e8b1af01525b661a00625243910e1b
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/backup/duplicity-backup.nix      | 174 ++++++++++++++++++
 2 files changed, 175 insertions(+)
 create mode 100644 nixos/modules/services/backup/duplicity-backup.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index adb21f7b7d95..43f8224cb9f6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -151,6 +151,7 @@
   ./services/backup/almir.nix
   ./services/backup/bacula.nix
   ./services/backup/crashplan.nix
+  ./services/backup/duplicity-backup.nix
   ./services/backup/mysql-backup.nix
   ./services/backup/postgresql-backup.nix
   ./services/backup/rsnapshot.nix
diff --git a/nixos/modules/services/backup/duplicity-backup.nix b/nixos/modules/services/backup/duplicity-backup.nix
new file mode 100644
index 000000000000..db04e2b5f642
--- /dev/null
+++ b/nixos/modules/services/backup/duplicity-backup.nix
@@ -0,0 +1,174 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.duplicityBackup;
+
+  cfgPackage = pkgs.duplicity-backup-sh;
+
+  duplicityBackupConfig = cfg: ''
+    ROOT="${cfg.root}"
+    DEST="${cfg.destination}"
+    ${optionalString (cfg.include != []) ''INCLIST=(
+      ${concatMapStringsSep " " (x: ''"${x}"'') cfg.include}
+    )''}
+    ${optionalString (cfg.exclude != []) ''EXCLIST=(
+      ${concatMapStringsSep " " (x: ''"${x}"'') cfg.exclude}
+    )''}
+    ENCRYPTION="${if cfg.encryption.enable
+      then "yes" else "no"
+    }"
+    ${optionalString cfg.encryption.enable ''
+      PASSPHRASE="${cfg.encryption.passphrase}"
+    ''}
+    CLEAN_UP_TYPE="${if cfg.cleanup.enable then cfg.cleanup.type else "none"}"
+    ${optionalString cfg.cleanup.enable '' 
+      CLEAN_UP_VARIABLE="${cfg.cleanup.var}"
+    ''}
+    HOSTNAME=${config.networking.hostName}
+    STATIC_OPTIONS="${cfg.options}"
+    LOGDIR="/var/log/duplicity-backup/"
+    LOG_FILE="duplicity-$(date +%Y-%m-%d_%H-%M).txt"
+    VERBOSITY="-v3"
+    ${cfg.extraConfig}
+  '';
+
+in {
+
+  options = {
+    services.duplicityBackup = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable Duplicity.
+        '';
+      };
+
+      onCalendar = mkOption {
+        type = types.str;
+        default = "02:00";
+        description = ''
+          Create backup on given date/time/interval, which must be in the
+          format described in
+          <citerefentry><refentrytitle>systemd.time</refentrytitle>
+          <manvolnum>7</manvolnum></citerefentry>.
+        '';
+      };
+
+      options = mkOption {
+        type = types.str;
+        default = "";
+        description = "Options to run duplicity with.";
+      };
+
+      extraConfig = mkOption {
+        type = types.str;
+        default = "";
+        description = "Extra configuration.";
+      };
+
+      root = mkOption {
+        type = types.str;
+        description = "Root-directory to backups.";
+      };
+
+      destination = mkOption {
+        type = types.str;
+        description = "Destination to store backups at.";
+      };
+
+      include = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = ''
+          List of directories to include.
+          Include everything if empty.
+        '';
+      };
+
+      exclude = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = "List of directories to exclude.";
+      };
+
+      encryption = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Whether to enable encryption.";
+        };
+        passphrase = mkOption {
+          type = types.str;
+          description = "Passphrase used for encryption.";
+        };
+      };
+
+      cleanup = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Whether to cleanup old backups.";
+        };
+        type = mkOption {
+          type = types.str;
+          default = "remove-all-but-n-full";
+          description = "CLEAN_UP_TYPE";
+        };
+        var = mkOption {
+          type = types.str;
+          default = "4";
+          description = "CLEAN_UP_VARIABLE";
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.etc = [
+      {
+        source = pkgs.writeTextFile {
+          name = "duplicity-backup.conf";
+          text = (duplicityBackupConfig cfg);
+        };
+        target = "duplicity-backup.conf";
+        mode = "0400";
+      }
+    ];
+
+    system.activationScripts.duplicity-backup = stringAfter [
+      "stdio" "users"
+    ] ''
+      mkdir -m 0700 -p /var/log/duplicity-backup
+      chown root /var/log/duplicity-backup
+    '';
+
+    systemd.services.duplicity-backup = {
+      description = "Incremental Backup using duplicity-backup.sh";
+      after = [ "network.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        PermissionsStartOnly = true;
+      };
+      script = ''
+        ${cfgPackage}/bin/duplicity-backup.sh \
+          -c /etc/duplicity-backup.conf \
+          --backup
+      '';
+    };
+
+    systemd.timers.duplicity-backup = {
+      wantedBy = [ "multi-user.target" ];
+      timerConfig = {
+        Unit = "duplicity-backup.service";
+        OnCalendar = cfg.onCalendar;
+        Persistent = "true";
+      };
+    };
+  };
+
+}
