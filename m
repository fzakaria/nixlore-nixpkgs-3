From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: mysqlBackup / postgresqlBackup filename patterns
Date: Sun, 09 Jul 2017 23:17:27 +0000
Message-ID: <27267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27267
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using both services to make (easy) backups of DBs, mostly within containers.
For some databases it is interesting to keep a history, i.e. not overwriting the file.

Currently I am using this patch to have a unique name:

```diff
diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
index 4a5ebebc68..61b7934bac 100644
--- a/nixos/modules/services/backup/postgresql-backup.nix
+++ b/nixos/modules/services/backup/postgresql-backup.nix
@@ -9,7 +9,7 @@ let
 
   postgresqlBackupCron = db:
     ''
-      ${config.services.postgresqlBackup.period} root ${config.services.postgresql.package}/bin/pg_dump ${db} | ${gzip}/bin/gzip -c > ${location}/${db}.gz
+      ${config.services.postgresqlBackup.period} root ${config.services.postgresql.package}/bin/pg_dump ${db} | ${gzip}/bin/gzip -c > ${location}/${db}_$(date --iso-8601=minutes).gz
     '';
 
 in
```

I believe that this is useful for others as well, so I'd like to create a PR, but before I'd like to hear some opinions.
My idea is to introduce `services.postgresqlBackup.pattern` which defaults to an empty string and if supplied will be appended so...

```
${config.services.postgresql.package}/bin/pg_dump ${db} | ${gzip}/bin/gzip -c > ${location}/${db}${optionalString (cfg.pattern != null) "_${cfg.pattern}"}.gz
```

This will however amass backups without deleting them. Some cleanup needs to be done manually or by another cronjob.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27267
