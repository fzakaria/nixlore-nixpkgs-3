From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] passopolis: add enablePostgresqlDatabase option
Date: Fri, 19 May 2017 03:09:48 +0000
Message-ID: <25907.patch.bb2ac0a0bfa5@nixpkgs.nixlore.dev>
In-Reply-To: <25907@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907/commits/bb2ac0a0bfa5d9d986bf4ffea1a159566eaff43a
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/passopolis.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/passopolis.nix b/nixos/modules/services/misc/passopolis.nix
index bc3770d3e32d..05af536f3923 100644
--- a/nixos/modules/services/misc/passopolis.nix
+++ b/nixos/modules/services/misc/passopolis.nix
@@ -37,6 +37,13 @@ in {
         description = "Database name";
       };
 
+      enablePostgreSQLDatabase = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to enable a local postgresql service as database for passopolis
+        '';
+      };
     };
 
   };
@@ -46,30 +53,30 @@ in {
 
   config = mkIf cfg.enable {
 
-    users.extraUsers.passopolis =
-    {
+    users.extraUsers.passopolis = {
       name = cfg.user;
       description = "Passopolis service user";
     };
 
-    systemd.services.passopolis =
-    {
+    services.postgresql.enable = mkDefault true;
+
+    systemd.services.passopolis = {
       description = "Passopolis service";
       after = [ "network.target" "postgresql.service" ];
       wantedBy = [ "multi-user.target" ];
-      path = with pkgs; [
+      path = with pkgs; optionals cfg.enablePostgreSQLDatabase [
         config.services.postgresql.package
       ];
       preStart = ''
       mkdir -p ${cfg.statePath}
       chown ${cfg.user} ${cfg.statePath}
-      if [ "${cfg.databaseHost}" = "127.0.0.1" ]; then
+      ${lib.optionalString cfg.enablePostgreSQLDatabase ''
         if ! test -e "${cfg.statePath}/db-created"; then
           psql postgres -c "CREATE ROLE ${cfg.user} WITH LOGIN NOCREATEDB NOCREATEROLE NOCREATEUSER"
           ${config.services.postgresql.package}/bin/createdb --owner ${cfg.user} ${cfg.databaseName} || true
           touch "${cfg.statePath}/db-created"
         fi
-      fi
+      ''}
       '';
 
       serviceConfig = {
