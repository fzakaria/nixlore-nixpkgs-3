From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] nixos/mastodon: add smtp.authenticate option
Date: Thu, 30 Jan 2020 05:17:38 +0000
Message-ID: <78810.patch.f855b4cae32c@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/f855b4cae32c15ff594f2a5792386959b54259ac
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index aa6cefc3e24a..2fc4c8deff66 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -10,7 +10,6 @@ let
     NODE_ENV = "production";
 
     DB_USER = cfg.database.user;
-    SMTP_LOGIN  = cfg.smtp.user;
 
     REDIS_HOST = cfg.redis.host;
     REDIS_PORT = toString(cfg.redis.port);
@@ -26,7 +25,9 @@ let
     ES_ENABLED = if (cfg.elasticsearch.host != null) then "true" else "false";
     ES_HOST = cfg.elasticsearch.host;
     ES_PORT = toString(cfg.elasticsearch.port);
-  } // cfg.extraConfig;
+  }
+  // (if cfg.smtp.authenticate then { SMTP_LOGIN  = cfg.smtp.user; } else {})
+  // cfg.extraConfig;
 
   envFile = pkgs.writeText "mastodon.env" (lib.concatMapStrings (s: s + "\n") (
     (lib.concatLists (lib.mapAttrsToList (name: value:
@@ -248,6 +249,12 @@ in {
           default = true;
         };
 
+        authenticate = lib.mkOption {
+          description = "Authenticate with the SMTP server using username and password.";
+          type = lib.types.bool;
+          default = true;
+        };
+
         host = lib.mkOption {
           description = "SMTP host used when sending emails to users.";
           type = lib.types.str;
@@ -355,7 +362,9 @@ in {
         VAPID_PRIVATE_KEY=$(cat ${cfg.vapidPrivateKeyFile})
         VAPID_PUBLIC_KEY=$(cat ${cfg.vapidPublicKeyFile})
         DB_PASS="$(cat ${cfg.database.passwordFile})"
+      '' + (if cfg.smtp.authenticate then ''
         SMTP_PASSWORD="$(cat ${cfg.smtp.passwordFile})"
+      '' else "") + ''
         EOF
       '';
       serviceConfig = {
