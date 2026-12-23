From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wealthfolio: add OIDC options
Date: Wed, 23 Dec 2026 18:27:46 +0000
Message-ID: <606571.patch.67be4fe1397e@nixpkgs.nixlore.dev>
In-Reply-To: <606571@nixpkgs.nixlore.dev>
References: <606571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606571/commits/67be4fe1397ec12895e19527a882d3d0c80c436d
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Google Antigravity (Gemini)
---
 .../modules/services/web-apps/wealthfolio.nix | 183 +++++++++++++++++-
 1 file changed, 176 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/wealthfolio.nix b/nixos/modules/services/web-apps/wealthfolio.nix
index e19931fd24d9..a685d3ae8755 100644
--- a/nixos/modules/services/web-apps/wealthfolio.nix
+++ b/nixos/modules/services/web-apps/wealthfolio.nix
@@ -51,7 +51,7 @@ in
       example = lib.literalExpression "config.age.secrets.wealthfolio-hash.path";
       description = ''
         Path to a file containing the Argon2id PHC string defining the login password.
-        Required for web access unless `authRequired` is false.
+        Required for web access unless `authRequired` is false or `oidc.enable` is true.
 
         Generate with: `printf 'your-password' | argon2 yoursalt16chars! -id -e`
       '';
@@ -129,6 +129,127 @@ in
         run `wealthfolio-server db encrypt` against your data directory before enabling.
       '';
     };
+
+    oidc = {
+      enable = lib.mkEnableOption "OIDC authentication for Wealthfolio";
+
+      issuerUrl = lib.mkOption {
+        type = lib.types.nullOr lib.types.nonEmptyStr;
+        default = null;
+        example = "https://auth.example.com/application/o/wealthfolio/";
+        description = ''
+          OIDC issuer URL. Discovery queries `<issuerUrl>/.well-known/openid-configuration`.
+          Required when `oidc.enable` is true.
+        '';
+      };
+
+      clientId = lib.mkOption {
+        type = lib.types.nullOr lib.types.nonEmptyStr;
+        default = null;
+        example = "wealthfolio";
+        description = ''
+          OIDC client ID registered with the identity provider.
+          Required when `oidc.enable` is true.
+        '';
+      };
+
+      clientSecretFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = lib.literalExpression "config.age.secrets.wealthfolio-oidc-secret.path";
+        description = ''
+          Path to a file containing the OIDC client secret for confidential clients.
+          Optional because PKCE is always used; omit for public clients.
+        '';
+      };
+
+      redirectUrl = lib.mkOption {
+        type = lib.types.nullOr lib.types.nonEmptyStr;
+        default = null;
+        example = "https://wealthfolio.example.com/api/v1/auth/oidc/callback";
+        description = ''
+          OIDC redirect callback URL registered with the identity provider and reachable by browsers.
+          Required when `oidc.enable` is true.
+        '';
+      };
+
+      scopes = lib.mkOption {
+        type = lib.types.listOf lib.types.nonEmptyStr;
+        default = [
+          "openid"
+          "email"
+          "profile"
+        ];
+        description = "OIDC scopes to request from the identity provider.";
+      };
+
+      allowedEmails = lib.mkOption {
+        type = lib.types.listOf lib.types.nonEmptyStr;
+        default = [ ];
+        example = [ "you@example.com" ];
+        description = ''
+          Email addresses allowed to sign in via OIDC (matched against the ID token's
+          `email` claim when `email_verified` is `true`).
+
+          When `oidc.enable` is true, at least one of `allowedEmails`, `allowedSubs`, or
+          `allowAny` must be configured.
+        '';
+      };
+
+      allowedSubs = lib.mkOption {
+        type = lib.types.listOf lib.types.nonEmptyStr;
+        default = [ ];
+        example = [ "00000000-0000-0000-0000-000000000000" ];
+        description = ''
+          OIDC subject (`sub`) claims allowed to sign in. Recommended over `allowedEmails`
+          on shared or multi-tenant identity providers.
+
+          When `oidc.enable` is true, at least one of `allowedEmails`, `allowedSubs`, or
+          `allowAny` must be configured.
+        '';
+      };
+
+      allowAny = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to allow any user authenticated by the identity provider when neither
+          `allowedEmails` nor `allowedSubs` is set.
+
+          Security Note: Only safe on a dedicated single-user identity provider; on a
+          shared or multi-tenant provider this grants every authenticated user full access.
+        '';
+      };
+
+      postLogoutRedirectUrl = lib.mkOption {
+        type = lib.types.nullOr lib.types.nonEmptyStr;
+        default = null;
+        example = "https://wealthfolio.example.com/";
+        description = ''
+          URL the identity provider redirects to after RP-Initiated Logout. Must be
+          registered with the identity provider. When `null`, the parameter is omitted.
+        '';
+      };
+
+      rpLogout = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to perform RP-Initiated Logout when the identity provider advertises
+          an `end_session_endpoint`. Set to `false` to force local-only logout.
+        '';
+      };
+
+      caFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = "/etc/ssl/certs/internal-ca.pem";
+        description = ''
+          Path to a PEM bundle of extra root certificates trusted for OIDC HTTP traffic
+          only (e.g., an identity provider behind a private CA).
+        '';
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -140,12 +261,30 @@ in
         message = "services.wealthfolio: secretKeyFile must be provided.";
       }
       {
-        assertion = cfg.authRequired -> cfg.authPasswordHashFile != null;
-        message = "services.wealthfolio: authPasswordHashFile must be provided when authRequired is true.";
+        assertion = cfg.authRequired -> (cfg.authPasswordHashFile != null || cfg.oidc.enable);
+        message = "services.wealthfolio: authPasswordHashFile must be provided or oidc.enable must be true when authRequired is true.";
+      }
+      {
+        assertion = (cfg.authRequired || cfg.oidc.enable) -> cfg.corsAllowOrigins != "*";
+        message = "services.wealthfolio: corsAllowOrigins cannot be '*' when authentication is enabled. Provide an explicit domain.";
       }
       {
-        assertion = cfg.authRequired -> cfg.corsAllowOrigins != "*";
-        message = "services.wealthfolio: corsAllowOrigins cannot be '*' when authRequired is true. Provide an explicit domain.";
+        assertion = cfg.oidc.enable -> cfg.oidc.issuerUrl != null;
+        message = "services.wealthfolio: oidc.issuerUrl must be provided when oidc.enable is true.";
+      }
+      {
+        assertion = cfg.oidc.enable -> cfg.oidc.clientId != null;
+        message = "services.wealthfolio: oidc.clientId must be provided when oidc.enable is true.";
+      }
+      {
+        assertion = cfg.oidc.enable -> cfg.oidc.redirectUrl != null;
+        message = "services.wealthfolio: oidc.redirectUrl must be provided when oidc.enable is true.";
+      }
+      {
+        assertion =
+          cfg.oidc.enable
+          -> (cfg.oidc.allowedEmails != [ ] || cfg.oidc.allowedSubs != [ ] || cfg.oidc.allowAny);
+        message = "services.wealthfolio: at least one of oidc.allowedEmails, oidc.allowedSubs, or oidc.allowAny must be set when oidc.enable is true.";
       }
     ];
 
@@ -165,7 +304,31 @@ in
         WF_REQUEST_TIMEOUT_MS = toString cfg.requestTimeoutMs;
         WF_LOG_FORMAT = cfg.logFormat;
         WF_DB_REQUIRE_ENCRYPTION = lib.boolToString cfg.requireDatabaseEncryption;
-      };
+      }
+      // lib.optionalAttrs cfg.oidc.enable (
+        {
+          WF_OIDC_ISSUER_URL = cfg.oidc.issuerUrl;
+          WF_OIDC_CLIENT_ID = cfg.oidc.clientId;
+          WF_OIDC_REDIRECT_URL = cfg.oidc.redirectUrl;
+          WF_OIDC_ALLOW_ANY = lib.boolToString cfg.oidc.allowAny;
+          WF_OIDC_RP_LOGOUT = lib.boolToString cfg.oidc.rpLogout;
+        }
+        // lib.optionalAttrs (cfg.oidc.scopes != [ ]) {
+          WF_OIDC_SCOPES = lib.concatStringsSep " " cfg.oidc.scopes;
+        }
+        // lib.optionalAttrs (cfg.oidc.allowedEmails != [ ]) {
+          WF_OIDC_ALLOWED_EMAILS = lib.concatStringsSep "," cfg.oidc.allowedEmails;
+        }
+        // lib.optionalAttrs (cfg.oidc.allowedSubs != [ ]) {
+          WF_OIDC_ALLOWED_SUBS = lib.concatStringsSep "," cfg.oidc.allowedSubs;
+        }
+        // lib.optionalAttrs (cfg.oidc.postLogoutRedirectUrl != null) {
+          WF_OIDC_POST_LOGOUT_REDIRECT_URL = cfg.oidc.postLogoutRedirectUrl;
+        }
+        // lib.optionalAttrs (cfg.oidc.caFile != null) {
+          WF_OIDC_CA_FILE = cfg.oidc.caFile;
+        }
+      );
 
       script = ''
         ${lib.optionalString (
@@ -174,6 +337,9 @@ in
         ${lib.optionalString (
           cfg.authPasswordHashFile != null
         ) "export WF_AUTH_PASSWORD_HASH=$(<\"$CREDENTIALS_DIRECTORY/auth_hash\")"}
+        ${lib.optionalString (
+          cfg.oidc.enable && cfg.oidc.clientSecretFile != null
+        ) "export WF_OIDC_CLIENT_SECRET=\"$(<\"$CREDENTIALS_DIRECTORY/oidc_client_secret\")\""}
 
         exec ${lib.getExe cfg.package}
       '';
@@ -181,7 +347,10 @@ in
       serviceConfig = {
         LoadCredential =
           lib.optional (cfg.secretKeyFile != null) "secret_key:${cfg.secretKeyFile}"
-          ++ lib.optional (cfg.authPasswordHashFile != null) "auth_hash:${cfg.authPasswordHashFile}";
+          ++ lib.optional (cfg.authPasswordHashFile != null) "auth_hash:${cfg.authPasswordHashFile}"
+          ++ lib.optional (
+            cfg.oidc.enable && cfg.oidc.clientSecretFile != null
+          ) "oidc_client_secret:${cfg.oidc.clientSecretFile}";
 
         DynamicUser = true;
         StateDirectory = "wealthfolio";
