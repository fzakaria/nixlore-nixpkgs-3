From: "abanksss" <25509383+abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/freshrss: add Apache and OIDC support
Date: Tue, 01 Dec 2026 06:25:54 +0000
Message-ID: <595963.patch.64fc98a1408c@nixpkgs.nixlore.dev>
In-Reply-To: <595963@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963/commits/64fc98a1408c5c19c1657d4a7a0c62ead1227bdb
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201062554.oO0FL2vwJhSqlvfnsHMIT8tk5ACJ_SSlJb52THJ2hzo@z>

Assisted-by: ChatGPT (GPT-6)
---
 nixos/modules/services/web-apps/freshrss.nix | 112 +++++++++++++++++--
 1 file changed, 104 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index dee163f95a8e..707525ae8301 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -169,19 +169,22 @@ in
       type = types.enum [
         "nginx"
         "caddy"
+        "httpd"
       ];
       default = "nginx";
       description = ''
-        Whether to use nginx or caddy for virtual host management.
+        Whether to use nginx, caddy or Apache httpd for virtual host management.
 
         Further nginx configuration can be done by adapting `services.nginx.virtualHosts.<name>`.
         See [](#opt-services.nginx.virtualHosts) for further information.
 
         Further caddy configuration can be done by adapting `services.caddy.virtualHosts.<name>`.
         See [](#opt-services.caddy.virtualHosts) for further information.
+
+        Further Apache configuration can be done by adapting `services.httpd.virtualHosts.<name>`.
+        See [](#opt-services.httpd.virtualHosts) for further information.
       '';
     };
-
     virtualHost = mkOption {
       type = types.str;
       default = "freshrss";
@@ -210,12 +213,36 @@ in
         "form"
         "http_auth"
         "none"
+        "oidc"
       ];
       default = "form";
       description = "Authentication type for FreshRSS.";
     };
 
     api.enable = mkEnableOption "API access for mobile apps and third-party clients (Google Reader API and Fever API). Users must set individual API passwords in their profile settings";
+
+    oidc = {
+      issuer = mkOption {
+        type = types.str;
+        description = "OIDC issuer URL.";
+      };
+
+      clientId = mkOption {
+        type = types.str;
+        default = "freshrss";
+        description = "OIDC client ID.";
+      };
+
+      clientSecretFile = mkOption {
+        type = types.path;
+        description = "File containing the OIDC client secret.";
+      };
+
+      cryptoPassphraseFile = mkOption {
+        type = types.path;
+        description = "File containing the OIDC encryption passphrase.";
+      };
+    };
   };
 
   config =
@@ -257,12 +284,16 @@ in
       };
     in
     mkIf cfg.enable {
-      assertions = mkIf (cfg.authType == "form") [
+      services.freshrss.webserver = mkIf (cfg.authType == "oidc") (mkDefault "httpd");
+
+      assertions = [
         {
-          assertion = cfg.passwordFile != null;
-          message = ''
-            `passwordFile` must be supplied when using "form" authentication!
-          '';
+          assertion = cfg.authType != "form" || cfg.passwordFile != null;
+          message = ''`passwordFile` must be supplied when using "form" authentication!'';
+        }
+        {
+          assertion = cfg.authType != "oidc" || cfg.webserver == "httpd";
+          message = ''FreshRSS OIDC authentication requires services.freshrss.webserver = "httpd".'';
         }
       ];
 
@@ -306,6 +337,71 @@ in
         };
       };
 
+      # Set up a Apache httpd virtual host
+      services.httpd = mkIf (cfg.webserver == "httpd") {
+        enable = true;
+        extraModules = [
+          "proxy_fcgi"
+        ]
+        ++ optional (cfg.authType == "oidc") {
+          name = "auth_openidc";
+          path = "${pkgs.mod_auth_openidc}/modules/mod_auth_openidc.so";
+        };
+
+        virtualHosts.${cfg.virtualHost} = {
+          documentRoot = "${cfg.package}/p";
+          extraConfig = ''
+            AllowEncodedSlashes On
+            DirectoryIndex index.php
+
+            <Directory "${cfg.package}/p">
+              Options FollowSymLinks
+              Require all granted
+              Include "${cfg.package}/p/.htaccess"
+
+              <FilesMatch "\.php$">
+                SetHandler "proxy:unix:${config.services.phpfpm.pools.${cfg.pool}.socket}|fcgi://localhost/"
+              </FilesMatch>
+            </Directory>
+
+            <Directory "${cfg.package}/p/api">
+              Include "${cfg.package}/p/api/.htaccess"
+            </Directory>
+
+            <Directory "${cfg.package}/p/i">
+              ExpiresActive Off
+              ${optionalString (cfg.authType == "oidc") ''
+                AuthType openid-connect
+                Require valid-user
+              ''}
+              IncludeOptional "${cfg.package}/p/i/.htaccess"
+            </Directory>
+
+            <Directory "${cfg.package}/p/themes">
+              Include "${cfg.package}/p/themes/.htaccess"
+            </Directory>
+          ''
+          + optionalString (cfg.authType == "oidc") ''
+            OIDCProviderMetadataURL "${removeSuffix "/" cfg.oidc.issuer}/.well-known/openid-configuration"
+            OIDCClientID "${cfg.oidc.clientId}"
+            OIDCClientSecret "exec:${pkgs.coreutils}/bin/cat /run/credentials/httpd.service/freshrss-oidc-client-secret"
+            OIDCCryptoPassphrase "exec:${pkgs.coreutils}/bin/cat /run/credentials/httpd.service/freshrss-oidc-crypto"
+            OIDCRedirectURI /i/oidc/
+            OIDCDefaultURL /i/
+            OIDCRemoteUserClaim preferred_username
+            OIDCScope "openid profile"
+            OIDCXForwardedHeaders X-Forwarded-Host X-Forwarded-Proto
+          '';
+        };
+      };
+
+      systemd.services.httpd = mkIf (cfg.authType == "oidc") {
+        serviceConfig.LoadCredential = [
+          "freshrss-oidc-client-secret:${cfg.oidc.clientSecretFile}"
+          "freshrss-oidc-crypto:${cfg.oidc.cryptoPassphraseFile}"
+        ];
+      };
+
       # Set up phpfpm pool
       services.phpfpm.pools = mkIf (cfg.pool != null) {
         ${cfg.pool} = {
@@ -344,7 +440,7 @@ in
           settingsFlags = concatStringsSep " \\\n    " (
             mapAttrsToList (k: v: "${k} ${toString v}") {
               "--default-user" = ''"${cfg.defaultUser}"'';
-              "--auth-type" = ''"${cfg.authType}"'';
+              "--auth-type" = ''"${if cfg.authType == "oidc" then "http_auth" else cfg.authType}"'';
               "--base-url" = ''"${cfg.baseUrl}"'';
               "--language" = ''"${cfg.language}"'';
               "--db-type" = ''"${cfg.database.type}"'';
