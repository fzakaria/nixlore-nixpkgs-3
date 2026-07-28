From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/dawarich: add environmentSecrets option
Date: Tue, 28 Jul 2026 22:48:23 +0000
Message-ID: <546856.patch.360d74bad230@nixpkgs.nixlore.dev>
In-Reply-To: <546856@nixpkgs.nixlore.dev>
References: <546856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546856/commits/360d74bad2308921dcb97662dac914441c6d4aec
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #545545
---
 nixos/modules/services/web-apps/dawarich.nix | 35 ++++++++++++++------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
index 18b80d67ecf2..1ef188ed780d 100644
--- a/nixos/modules/services/web-apps/dawarich.nix
+++ b/nixos/modules/services/web-apps/dawarich.nix
@@ -131,16 +131,7 @@ let
   defaultSecretKeyBaseFile = "${dataDir}/secrets/secret-key-base";
   defaultArchiveEncryptionKeyFile = "${dataDir}/secrets/archive-encryption-key";
   needsGenCredentialsUnit = cfg.secretKeyBaseFile == null || cfg.archiveEncryptionKeyFile == null;
-  credentials = {
-    SECRET_KEY_BASE = lib.defaultTo defaultSecretKeyBaseFile cfg.secretKeyBaseFile;
-    ARCHIVE_ENCRYPTION_KEY = lib.defaultTo defaultArchiveEncryptionKeyFile cfg.archiveEncryptionKeyFile;
-  }
-  // lib.optionalAttrs (cfg.database.passwordFile != null) {
-    DATABASE_PASSWORD = cfg.database.passwordFile;
-  }
-  // lib.optionalAttrs (cfg.smtp.passwordFile != null) {
-    SMTP_PASSWORD = cfg.smtp.passwordFile;
-  };
+  credentials = cfg.environmentSecrets;
   loadCredentialsIntoEnv = lib.concatMapAttrsStringSep "\n" (
     name: _: ''export ${name}="$(systemd-creds cat ${name})"''
   ) credentials;
@@ -541,6 +532,17 @@ in
         '';
       };
 
+      environmentSecrets = lib.mkOption {
+        type = with lib.types; attrsOf path;
+        default = { };
+        description = ''
+          Extra environment variables to pass to all dawarich services, loaded from the given file via systemd credentials.
+        '';
+        example = {
+          OIDC_CLIENT_SECRET = "/run/keys/dawarich-oidc-client-secret";
+        };
+      };
+
       extraEnvFiles = lib.mkOption {
         type = with lib.types; listOf path;
         default = [ ];
@@ -578,6 +580,19 @@ in
           }
         ];
 
+        services.dawarich = {
+          environmentSecrets = {
+            SECRET_KEY_BASE = lib.defaultTo defaultSecretKeyBaseFile cfg.secretKeyBaseFile;
+            ARCHIVE_ENCRYPTION_KEY = lib.defaultTo defaultArchiveEncryptionKeyFile cfg.archiveEncryptionKeyFile;
+          }
+          // lib.optionalAttrs (cfg.database.passwordFile != null) {
+            DATABASE_PASSWORD = cfg.database.passwordFile;
+          }
+          // lib.optionalAttrs (cfg.smtp.passwordFile != null) {
+            SMTP_PASSWORD = cfg.smtp.passwordFile;
+          };
+        };
+
         environment.systemPackages = [
           dawarichConsole
           dawarichRails
