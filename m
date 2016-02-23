From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fixup! gitlab: 8.0.5 -> 8.5.0, service improvements
Date: Tue, 23 Feb 2016 17:16:38 +0000
Message-ID: <13396.patch.3fd51a9ab206@nixpkgs.nixlore.dev>
In-Reply-To: <13396@nixpkgs.nixlore.dev>
References: <13396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13396/commits/3fd51a9ab20660ef4153436ece24b23dc65bccc0
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some debugging and development leftovers.
---
 nixos/modules/services/misc/gitlab.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 074f1a040b8b..eef23a0ae42c 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -39,6 +39,7 @@ let
   '';
 
   gitlabConfig = {
+    # These are the default settings from config/gitlab.example.yml
     production = flip recursiveUpdate cfg.extraConfig {
       gitlab = {
         host = cfg.host;
@@ -52,7 +53,7 @@ let
         default_projects_features = {
           issues = true;
           merge_requests = true;
-          wiki = false;
+          wiki = true;
           snippets = false;
           builds = true;
         };
@@ -241,7 +242,7 @@ in {
 
       extraConfig = mkOption {
         type = types.attrs;
-        default = "";
+        default = {};
         example = {
           gitlab = {
             default_projects_features = {
@@ -348,7 +349,6 @@ in {
         gitAndTools.git
         openssh
         nodejs
-        sudo
       ];
       preStart = ''
         mkdir -p ${cfg.backupPath}
@@ -400,7 +400,7 @@ in {
 
         if [ "${cfg.databaseHost}" = "127.0.0.1" ]; then
           if ! test -e "${cfg.statePath}/db-created"; then
-            psql postgres -c "CREATE ROLE gitlab WITH LOGIN CREATEDB NOCREATEROLE NOCREATEUSER ENCRYPTED PASSWORD '${cfg.databasePassword}'"
+            psql postgres -c "CREATE ROLE gitlab WITH LOGIN NOCREATEDB NOCREATEROLE NOCREATEUSER ENCRYPTED PASSWORD '${cfg.databasePassword}'"
             ${config.services.postgresql.package}/bin/createdb --owner gitlab gitlab || true
             touch "${cfg.statePath}/db-created"
 
