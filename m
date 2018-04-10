From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/61] nixos/postgresql-backup: migrate to new module API
Date: Tue, 10 Apr 2018 18:24:13 +0000
Message-ID: <38698.patch.364c06bc3f6f@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/364c06bc3f6ff273459e25f6e3d49cd9465faeb4
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../services/backup/postgresql-backup.nix     | 74 +++++++++----------
 1 file changed, 36 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
index 2ec78ce6f2cf..039c07946318 100644
--- a/nixos/modules/services/backup/postgresql-backup.nix
+++ b/nixos/modules/services/backup/postgresql-backup.nix
@@ -3,46 +3,44 @@
 with lib;
 
 let
-
   cfg = config.services.postgresqlBackup;
 
-  postgresqlBackupService = db :
-    {
-      enable = true;
-
-      description = "Backup of database ${db}";
-
-      requires = [ "postgresql.service" ];
-
-      preStart = ''
-        mkdir -m 0700 -p ${cfg.location}
-        chown postgres ${cfg.location}
-      '';
-
-      script = ''
-        if [ -e ${cfg.location}/${db}.sql.gz ]; then
-          ${pkgs.coreutils}/bin/mv ${cfg.location}/${db}.sql.gz ${cfg.location}/${db}.prev.sql.gz
-        fi
-
-        ${config.services.postgresql.package}/bin/pg_dump ${cfg.pgdumpOptions} ${db} | \
-          ${pkgs.gzip}/bin/gzip -c > ${cfg.location}/${db}.sql.gz
-      '';
-
-      serviceConfig = {
-        Type = "oneshot";
-        PermissionsStartOnly = "true";
-        User = "postgres";
-      };
-
-      startAt = cfg.startAt;
+  postgresqlBackupService = db: {
+    description = "Backup of database ${db}";
+    enable = true;
+    requires = [ "postgresql.service" ];
+    startAt = cfg.startAt;
+
+    preStart = ''
+      mkdir -m 0700 -p ${cfg.location}
+      chown postgres ${cfg.location}
+    '';
+
+    script = ''
+      # Use the same PATH as the PostgreSQL instance, as it's configured
+      # with plugins and extensions. This is a bit of a hack; we can't easily
+      # set the nixos systemd options to do this, because the path is already
+      # constructed and is too long by the time the systemd.nix module examines
+      # it
+      export PATH="${config.systemd.services.postgresql.environment.PATH}"
+
+      if [ -e ${cfg.location}/${db}.sql.gz ]; then
+        mv ${cfg.location}/${db}.sql.gz ${cfg.location}/${db}.prev.sql.gz
+      fi
+
+      pg_dump ${cfg.pgdumpOptions} ${db} | ${pkgs.gzip}/bin/gzip -c > ${cfg.location}/${db}.sql.gz
+    '';
+
+    serviceConfig = {
+      Type = "oneshot";
+      PermissionsStartOnly = "true";
+      User = "postgres";
     };
+  };
 
 in {
-
   options = {
-
     services.postgresqlBackup = {
-
       enable = mkOption {
         default = false;
         description = ''
@@ -81,14 +79,14 @@ in {
         '';
       };
     };
-
   };
 
   config = mkIf config.services.postgresqlBackup.enable {
 
-    systemd.services = listToAttrs (map (db : {
-          name = "postgresqlBackup-${db}";
-          value = postgresqlBackupService db; } ) cfg.databases);
-  };
+    systemd.services = listToAttrs (map (db: {
+      name = "postgresqlBackup-${db}";
+      value = postgresqlBackupService db;
+    }) cfg.databases);
 
+  };
 }
