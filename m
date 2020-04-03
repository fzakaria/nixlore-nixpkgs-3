From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/postgresql: replace usage of ensureDatabases and ensureUsers options with new statements option
Date: Fri, 03 Apr 2020 00:58:54 +0000
Message-ID: <84146.patch.657f19251a71@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146/commits/657f19251a71597582fc5544b382fe41a961e085
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix  | 11 ++++-------
 nixos/modules/services/misc/gitlab.nix | 27 ++++++--------------------
 2 files changed, 10 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index f8bcedc94fe2..99f2807af4a9 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -335,13 +335,10 @@ in
 
     services.postgresql = optionalAttrs (usePostgresql && cfg.database.createDatabase) {
       enable = mkDefault true;
-
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "DATABASE ${cfg.database.name}" = "ALL PRIVILEGES"; };
-        }
-      ];
+      statements = ''
+        select 'create role ${cfg.database.user}' where not exists (select from pg_roles where rolname = '${cfg.database.user}')\gexec
+        select 'create database ${cfg.database.name} owner ${cfg.database.user}' where not exists (select from pg_database where datname = '${cfg.database.name}')\gexec
+      '';
     };
 
     services.mysql = optionalAttrs (useMysql && cfg.database.createDatabase) {
diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index be59b53e5ce0..a127083c89e3 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -616,28 +616,13 @@ in {
     # We use postgres as the main data store.
     services.postgresql = optionalAttrs databaseActuallyCreateLocally {
       enable = true;
-      ensureUsers = singleton { name = cfg.databaseUsername; };
+      statements = ''
+        select 'create user "${cfg.databaseUsername}"' where not exists (select from pg_roles where rolname = '${cfg.databaseUsername}')\gexec
+        select 'create database "${cfg.databaseName}" owner "${cfg.databaseUsername}"' where not exists (select from pg_database where datname = '${cfg.databaseName}')\gexec
+        \c '${cfg.databaseName}'
+        create extension if not exists pg_trgm
+      '';
     };
-    # The postgresql module doesn't currently support concepts like
-    # objects owners and extensions; for now we tack on what's needed
-    # here.
-    systemd.services.postgresql.postStart = mkAfter (optionalString databaseActuallyCreateLocally ''
-      set -eu
-
-      $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.databaseName}'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "${cfg.databaseName}" OWNER "${cfg.databaseUsername}"'
-      current_owner=$($PSQL -tAc "SELECT pg_catalog.pg_get_userbyid(datdba) FROM pg_catalog.pg_database WHERE datname = '${cfg.databaseName}'")
-      if [[ "$current_owner" != "${cfg.databaseUsername}" ]]; then
-          $PSQL -tAc 'ALTER DATABASE "${cfg.databaseName}" OWNER TO "${cfg.databaseUsername}"'
-          if [[ -e "${config.services.postgresql.dataDir}/.reassigning_${cfg.databaseName}" ]]; then
-              echo "Reassigning ownership of database ${cfg.databaseName} to user ${cfg.databaseUsername} failed on last boot. Failing..."
-              exit 1
-          fi
-          touch "${config.services.postgresql.dataDir}/.reassigning_${cfg.databaseName}"
-          $PSQL "${cfg.databaseName}" -tAc "REASSIGN OWNED BY \"$current_owner\" TO \"${cfg.databaseUsername}\""
-          rm "${config.services.postgresql.dataDir}/.reassigning_${cfg.databaseName}"
-      fi
-      $PSQL '${cfg.databaseName}' -tAc "CREATE EXTENSION IF NOT EXISTS pg_trgm"
-    '');
 
     # Use postfix to send out mails.
     services.postfix.enable = mkDefault true;
