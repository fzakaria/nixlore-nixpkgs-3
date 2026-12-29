From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] nixos/bitwarden-directory-connector-cli: add Entra ID support
Date: Tue, 29 Dec 2026 09:56:45 +0000
Message-ID: <608865.patch.0ceb006132c0@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/0ceb006132c01d0902311018276e704b754018ce
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095645.CtEwnw4Il22dN5ffD7P__lLUiTRtFtPnyOYWRSYIkrk@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../bitwarden-directory-connector-cli.nix     | 65 ++++++++++++++++---
 1 file changed, 57 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
index 2826bd31c734..15eed5b60c03 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
@@ -8,11 +8,23 @@ with lib;
 let
   cfg = config.services.bitwarden-directory-connector-cli;
 
-  settings = pkgs.writeText "bitwarden-directory-connector-cli-settings.json" (
-    builtins.toJSON {
-      directoryLdap = builtins.fromJSON cfg.ldap.finalJSON;
-      sync = builtins.fromJSON cfg.sync.finalJSON;
+  directory =
+    {
+      ldap = {
+        type = 0;
+        settings.directoryLdap = builtins.fromJSON cfg.ldap.finalJSON;
+        secret = "ldap.password";
+      };
+      entra = {
+        type = 1;
+        settings.directoryEntra = cfg.entra;
+        secret = "entra.key";
+      };
     }
+    .${cfg.directory};
+
+  settings = pkgs.writeText "bitwarden-directory-connector-cli-settings.json" (
+    builtins.toJSON (directory.settings // { sync = builtins.fromJSON cfg.sync.finalJSON; })
   );
 in
 {
@@ -39,6 +51,15 @@ in
       description = "The interval when to run the connector. This uses systemd's OnCalendar syntax.";
     };
 
+    directory = mkOption {
+      type = types.enum [
+        "ldap"
+        "entra"
+      ];
+      default = "ldap";
+      description = "The type of directory to sync from.";
+    };
+
     ldap = mkOption {
       description = ''
         Options to configure the LDAP connection.
@@ -119,6 +140,29 @@ in
       );
     };
 
+    entra = {
+      tenant = mkOption {
+        type = types.str;
+        description = "The Entra ID tenant to sync from.";
+        example = "example.onmicrosoft.com";
+      };
+
+      applicationId = mkOption {
+        type = types.str;
+        description = "Application (client) ID of the app registration to authenticate as.";
+        example = "00000000-0000-0000-0000-000000000000";
+      };
+
+      identityAuthority = mkOption {
+        type = types.enum [
+          "login.microsoftonline.com"
+          "login.microsoftonline.us"
+        ];
+        default = "login.microsoftonline.com";
+        description = "The host to authenticate with.";
+      };
+    };
+
     sync = mkOption {
       description = ''
         Options to configure what gets synced.
@@ -216,7 +260,7 @@ in
             };
             userFilter = mkOption {
               type = types.str;
-              description = "LDAP filter for users.";
+              description = "LDAP or [Entra ID](https://bitwarden.com/help/microsoft-entra-id/#specify-sync-filters) filter for users.";
               example = "(memberOf=cn=sales,ou=groups,dc=example,dc=com)";
               default = "";
             };
@@ -243,7 +287,7 @@ in
             };
             groupFilter = mkOption {
               type = types.str;
-              description = "LDAP filter for groups.";
+              description = "LDAP or [Entra ID](https://bitwarden.com/help/microsoft-entra-id/#specify-sync-filters) filter for groups.";
               example = "(cn=sales)";
               default = "";
             };
@@ -258,6 +302,11 @@ in
         description = "Path to file that contains LDAP password for user in {option}`ldap.username";
       };
 
+      entra = mkOption {
+        type = types.str;
+        description = "Path to file that contains the client secret of the Entra ID app registration.";
+      };
+
       bitwarden = {
         client_path_id = mkOption {
           type = types.str;
@@ -317,8 +366,8 @@ in
           ${lib.getExe cfg.package} login
 
           # final config
-          ${lib.getExe cfg.package} config directory 0
-          ${lib.getExe cfg.package} config ldap.password --secretfile ${cfg.secrets.ldap}
+          ${lib.getExe cfg.package} config directory ${toString directory.type}
+          ${lib.getExe cfg.package} config ${directory.secret} --secretfile ${cfg.secrets.${cfg.directory}}
         '';
 
         serviceConfig = {
