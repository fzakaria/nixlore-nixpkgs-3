From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] passopolis: expose databaseUrl as option
Date: Fri, 19 May 2017 03:09:50 +0000
Message-ID: <25907.patch.f487bf295900@nixpkgs.nixlore.dev>
In-Reply-To: <25907@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907/commits/f487bf2959003572eb257a526a3dadce1c18afd6
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(does require a password)
---
 nixos/modules/services/misc/passopolis.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/passopolis.nix b/nixos/modules/services/misc/passopolis.nix
index 05af536f3923..f41db8d980b5 100644
--- a/nixos/modules/services/misc/passopolis.nix
+++ b/nixos/modules/services/misc/passopolis.nix
@@ -25,16 +25,18 @@ in {
         description = "The state directory";
       };
 
-      databaseHost = mkOption {
+      databaseUrl = mkOption {
         type = types.str;
-        default = "127.0.0.1";
-        description = "Database hostname";
+        default = "jdbc:postgresql://127.0.0.1:5432/${cfg.databaseName}";
+        description = ''
+          Database connection url, see also https://jdbc.postgresql.org/documentation/head/connect.html
+        '';
       };
 
       databaseName = mkOption {
         type = types.str;
         default = "passopolis";
-        description = "Database name";
+        description = "Database to create if <literal>config.services.passopolis.enablePostgreSQLDatabase</literal> is true";
       };
 
       enablePostgreSQLDatabase = mkOption {
@@ -82,7 +84,7 @@ in {
       serviceConfig = {
         PermissionsStartOnly = true; # preStart must be run as root
         Type = "simple";
-        ExecStart = "${pkgs.jre}/bin/java -DgenerateSecretsForTest=true -Ddatabase_url=jdbc:postgresql://${cfg.databaseHost}:5432/${cfg.databaseName} -ea -jar ${pkgs.passopolis}/share/java/mitrocore.jar";
+        ExecStart = "${pkgs.jre}/bin/java -DgenerateSecretsForTest=true -Ddatabase_url=${cfg.databaseUrl} -ea -jar ${pkgs.passopolis}/share/java/mitrocore.jar";
         User = cfg.user;
       };
     };
