From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tabbyapi: clean up & add apiTokensFile option
Date: Fri, 04 Dec 2026 18:17:31 +0000
Message-ID: <597598.patch.6a189eaeceaf@nixpkgs.nixlore.dev>
In-Reply-To: <597598@nixpkgs.nixlore.dev>
References: <597598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597598/commits/6a189eaeceaf30e28a767d090ba7807bfacfd3d6
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/tabbyapi.nix | 35 ++++++++++++++++----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/tabbyapi.nix b/nixos/modules/services/web-apps/tabbyapi.nix
index 008f08047d77..223d008500af 100644
--- a/nixos/modules/services/web-apps/tabbyapi.nix
+++ b/nixos/modules/services/web-apps/tabbyapi.nix
@@ -9,6 +9,8 @@ let
   cfg = config.services.tabbyapi;
   yamlFormat = pkgs.formats.yaml { };
   configFile = yamlFormat.generate "config.yml" cfg.settings;
+
+  dirType = lib.types.coercedTo lib.types.package toString lib.types.str;
 in
 {
   options.services.tabbyapi = {
@@ -22,6 +24,17 @@ in
       description = "Whether to open the firewall for the TabbyAPI port.";
     };
 
+    apiTokensFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.externalPath;
+      default = null;
+      example = "/run/secrets/tabbyapi-tokens.yml";
+      description = ''
+        Pre-define api tokens by specifying path to a "api_tokens.yml" file, have a look at:
+        https://github.com/theroyallab/tabbyAPI/wiki/03.-Usage#authentication
+        https://github.com/theroyallab/tabbyAPI/blob/main/api_tokens_sample.yml
+      '';
+    };
+
     settings = lib.mkOption {
       description = ''
         Configuration for TabbyAPI.
@@ -79,7 +92,7 @@ in
 
           model = {
             model_dir = lib.mkOption {
-              type = lib.types.str;
+              type = dirType;
               default = "models";
               description = ''
                 Directory to look for models.
@@ -93,6 +106,7 @@ in
                     fetchLFS = true;
                     hash = "sha256-n+9Mt7EZ3XHM0w8oGUZr4EBz91EFyp1VBpvl9Php/QM=";
                   };
+                })
               '';
             };
 
@@ -131,7 +145,7 @@ in
 
           draft_model = {
             draft_model_dir = lib.mkOption {
-              type = lib.types.str;
+              type = dirType;
               default = "models";
               description = ''
                 Directory to look for draft models
@@ -153,7 +167,7 @@ in
 
           lora = {
             lora_dir = lib.mkOption {
-              type = lib.types.str;
+              type = dirType;
               default = "loras";
               description = ''
                 Directory to look for LoRAs.
@@ -191,19 +205,23 @@ in
     ];
 
     systemd.services.tabbyapi = {
-      enable = true;
       wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
       description = "TabbyAPI - OAI compatible server for Exllama";
 
       # Triton & huggingface downloader need writable cache folders
       environment = {
         HOME = "/var/lib/tabbyapi";
         XDG_CACHE_HOME = "/var/lib/tabbyapi/.cache";
-        TRITON_CACHE_DIR = "/tmp/triton";
+        TRITON_CACHE_DIR = "/var/lib/tabbyapi/.cache/triton";
       };
 
       preStart = ''
         ln -sfn ${cfg.package}/share/tabbyapi/sampler_overrides sampler_overrides
+        ln -sfn ${cfg.package}/share/tabbyapi/templates templates
+      ''
+      + lib.optionalString (cfg.apiTokensFile != null) ''
+        ln -sfn "$CREDENTIALS_DIRECTORY/api_tokens.yml" api_tokens.yml
       '';
 
       serviceConfig = {
@@ -211,9 +229,12 @@ in
         Restart = "on-failure";
         StateDirectory = "tabbyapi";
         WorkingDirectory = "/var/lib/tabbyapi";
-        User = "tabbyapi";
-        Group = "tabbyapi";
         DynamicUser = true;
+        LoadCredential = lib.optional (cfg.apiTokensFile != null) "api_tokens.yml:${cfg.apiTokensFile}";
+        SupplementaryGroups = lib.optionals cfg.package.passthru.rocmSupport [
+          "render"
+          "video"
+        ];
 
         # Hardening
         ProtectSystem = "strict";
