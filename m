From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: change default superuser
Date: Wed, 31 Aug 2016 09:23:41 +0000
Message-ID: <18144.patch.b36827e015df@nixpkgs.nixlore.dev>
In-Reply-To: <18144@nixpkgs.nixlore.dev>
References: <18144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18144/commits/b36827e015dfde34414ce4e6cadc01082ed163fd
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every other distro is using the "postgres" superuser. Tooling shouldn't
depend on a default name for the postgres super user but it tend to do.

This change keeps the old "root" superuser around for existing databases
for backward-compatiblity reasons.
---
 nixos/modules/services/databases/postgresql.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 9988fc6e63be..9d0ef999f623 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -203,7 +203,8 @@ in
           ''
             # Initialise the database.
             if ! test -e ${cfg.dataDir}/PG_VERSION; then
-              initdb -U root
+              initdb -U postgres
+
               # See postStart!
               touch "${cfg.dataDir}/.first_startup"
             fi
@@ -240,6 +241,20 @@ in
                 sleep 0.1
             done
 
+            ensure_superuser() {
+              local user=$1
+              psql -d postgres -tAc "SELECT 1 FROM pg_roles WHERE rolname='$user'" \
+                | grep -q 1 || createuser -s "$user"
+            }
+
+            # upgrade existing systems with the new user
+            ensure_superuser postgres -s
+          '' + optionalString (versionOlder config.system.stateVersion "16.03")
+          ''
+            # deprecated 2016-08-31
+            ensure_superuser root -s
+          '' + ''
+
             if test -e "${cfg.dataDir}/.first_startup"; then
               ${optionalString (cfg.initialScript != null) ''
                 psql -f "${cfg.initialScript}" --port=${toString cfg.port} postgres
