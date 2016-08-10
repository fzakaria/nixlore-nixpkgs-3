From: "James Felix Black" <jfb@homonculus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Parameterize postgres over user/group
Date: Wed, 10 Aug 2016 18:34:26 +0000
Message-ID: <17643.patch.d68055b8431d@nixpkgs.nixlore.dev>
In-Reply-To: <17643@nixpkgs.nixlore.dev>
References: <17643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17643/commits/d68055b8431da53de66dabdcf2fdbd276c12a4d8
X-GitHub-Login: tftio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like to run postgres as my interactive user, so add the ability to
specify a user/group pair in the cfg. Defaults to existing
postgres:postgres pair.
---
 .../modules/services/databases/postgresql.nix | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 80ee32f4ee33..649d89b6da56 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -62,6 +62,18 @@ in
         '';
       };
 
+      user = mkOption {
+        type = types.str;
+        default = "postgres";
+        description = "User account under which Postgres runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "postgres";
+        description = "Group under which Postgres runs.";
+      };
+
       port = mkOption {
         type = types.int;
         default = 5432;
@@ -168,14 +180,18 @@ in
         host  all all ::1/128      md5
       '';
 
-    users.extraUsers.postgres =
-      { name = "postgres";
+    users.extraUsers = mkIf (cfg.user == "postgres") {
+      postgres = {
+        name = "postgres";
         uid = config.ids.uids.postgres;
         group = "postgres";
         description = "PostgreSQL server user";
       };
+    };
 
-    users.extraGroups.postgres.gid = config.ids.gids.postgres;
+    users.extraGroups = mkIf (cfg.user == "postgres") {
+      postgres.gid = config.ids.gids.postgres;
+    };
 
     environment.systemPackages = [ postgresql ];
 
@@ -195,7 +211,7 @@ in
             if ! test -e ${cfg.dataDir}/PG_VERSION; then
               mkdir -m 0700 -p ${cfg.dataDir}
               rm -f ${cfg.dataDir}/*.conf
-              chown -R postgres:postgres ${cfg.dataDir}
+              chown -R ${cfg.user}:${cfg.group} ${cfg.dataDir}
             fi
           ''; # */
 
@@ -218,8 +234,8 @@ in
 
         serviceConfig =
           { ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-            User = "postgres";
-            Group = "postgres";
+            User = "${cfg.user}";
+            Group = "${cfg.group}";
             PermissionsStartOnly = true;
 
             # Shut down Postgres using SIGINT ("Fast Shutdown mode").  See
