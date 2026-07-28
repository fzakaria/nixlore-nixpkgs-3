From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/dawarich: expose all env vars on cfg.environment
Date: Tue, 28 Jul 2026 22:48:25 +0000
Message-ID: <546856.patch.8d5109ebafdc@nixpkgs.nixlore.dev>
In-Reply-To: <546856@nixpkgs.nixlore.dev>
References: <546856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546856/commits/8d5109ebafdca56bdf8b54a72f4a597f492d980c
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows users to reference the environment variables in their
config, and, more importantly, avoids them silently being overridden,
since duplicates will now throw an evaluation error.
---
 nixos/modules/services/web-apps/dawarich.nix | 84 +++++++++-----------
 1 file changed, 39 insertions(+), 45 deletions(-)

diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
index de9d95d36461..d7a1f4dca21d 100644
--- a/nixos/modules/services/web-apps/dawarich.nix
+++ b/nixos/modules/services/web-apps/dawarich.nix
@@ -14,46 +14,6 @@ let
 
   isRedisUnixSocket = lib.hasPrefix "/" cfg.redis.host;
 
-  redisEnv =
-    if isRedisUnixSocket then
-      {
-        REDIS_URL = "unix://${config.services.redis.servers.dawarich.unixSocket}";
-      }
-    else
-      {
-        # Does not support passwords, but upstream does not provide an adequate env variable
-        # Perhaps patch or make a PR upstream in the future
-        REDIS_URL = "redis://${cfg.redis.host}:${toString cfg.redis.port}";
-      };
-
-  env = {
-    RAILS_ENV = "production";
-    NODE_ENV = "production";
-    BUNDLE_USER_HOME = "/tmp/bundle"; # will use private tmp inside systemd unit
-
-    SELF_HOSTED = "true";
-    STORE_GEODATA = "true";
-    APPLICATION_PROTOCOL = "http";
-    TIME_ZONE = config.time.timeZone; # otherwise upstream forces it to Europe/London
-    DOMAIN = cfg.localDomain;
-    APPLICATION_HOSTS = "127.0.0.1,::1,${cfg.localDomain}";
-
-    BOOTSNAP_CACHE_DIR = "/var/cache/dawarich/precompile";
-    LD_PRELOAD = "${lib.getLib pkgs.jemalloc}/lib/libjemalloc.so";
-
-    DATABASE_USER = cfg.database.user;
-    DATABASE_HOST = cfg.database.host;
-    DATABASE_NAME = cfg.database.name;
-    DATABASE_PORT = toString cfg.database.port;
-
-    SMTP_SERVER = cfg.smtp.host;
-    SMTP_PORT = toString cfg.smtp.port;
-    SMTP_FROM = cfg.smtp.fromAddress;
-    SMTP_USERNAME = cfg.smtp.user;
-  }
-  // redisEnv
-  // cfg.environment;
-
   systemCallFilter =
     let
       allowedSystemCalls = [
@@ -147,7 +107,7 @@ let
           export RAILS_ROOT="${cfg.package}"
           exec ${lib.getExe' cfg.package "rails"} "$@"
         '';
-        env' = lib.filterAttrs (_: value: value != null) env;
+        env' = lib.filterAttrs (_: value: value != null) cfg.environment;
         supplementaryGroups = lib.optionalString (cfg.redis.createLocally && isRedisUnixSocket) (
           lib.escapeShellArg "--property=SupplementaryGroups=${config.services.redis.servers.dawarich.group}"
         );
@@ -198,7 +158,7 @@ let
         requires = lib.optional needsGenCredentialsUnit "dawarich-init-credentials.service" ++ commonUnits;
         description = "Dawarich sidekiq${jobClassLabel}";
         wantedBy = [ "dawarich.target" ];
-        environment = env // {
+        environment = cfg.environment // {
           RAILS_MAX_THREADS = threads;
         };
         script = ''
@@ -580,6 +540,40 @@ in
         ];
 
         services.dawarich = {
+          environment = {
+            RAILS_ENV = "production";
+            NODE_ENV = "production";
+            BUNDLE_USER_HOME = "/tmp/bundle"; # will use private tmp inside systemd unit
+
+            SELF_HOSTED = "true";
+            STORE_GEODATA = "true";
+            APPLICATION_PROTOCOL = "http";
+            TIME_ZONE = config.time.timeZone; # otherwise upstream forces it to Europe/London
+            DOMAIN = cfg.localDomain;
+            APPLICATION_HOSTS = "127.0.0.1,::1,${cfg.localDomain}";
+
+            BOOTSNAP_CACHE_DIR = "/var/cache/dawarich/precompile";
+            LD_PRELOAD = "${lib.getLib pkgs.jemalloc}/lib/libjemalloc.so";
+
+            DATABASE_USER = cfg.database.user;
+            DATABASE_HOST = cfg.database.host;
+            DATABASE_NAME = cfg.database.name;
+            DATABASE_PORT = toString cfg.database.port;
+
+            SMTP_SERVER = cfg.smtp.host;
+            SMTP_PORT = toString cfg.smtp.port;
+            SMTP_FROM = cfg.smtp.fromAddress;
+            SMTP_USERNAME = cfg.smtp.user;
+
+            REDIS_URL =
+              if isRedisUnixSocket then
+                "unix://${config.services.redis.servers.dawarich.unixSocket}"
+              else
+                # Does not support passwords, but upstream does not provide an adequate env variable
+                # Perhaps patch or make a PR upstream in the future
+                "redis://${cfg.redis.host}:${toString cfg.redis.port}";
+          };
+
           environmentSecrets = {
             SECRET_KEY_BASE = lib.defaultTo defaultSecretKeyBaseFile cfg.secretKeyBaseFile;
             ARCHIVE_ENCRYPTION_KEY = lib.defaultTo defaultArchiveEncryptionKeyFile cfg.archiveEncryptionKeyFile;
@@ -629,7 +623,7 @@ in
             fi
           '';
 
-          environment = env;
+          environment = cfg.environment;
           serviceConfig = {
             Type = "oneshot";
             SyslogIdentifier = "dawarich-init-dirs";
@@ -663,7 +657,7 @@ in
             rails db:seed
           '';
           path = [ cfg.package ];
-          environment = env;
+          environment = cfg.environment;
           serviceConfig = {
             Type = "oneshot";
             LoadCredential = loadCredentials;
@@ -721,7 +715,7 @@ in
             })
           ];
           description = "Dawarich web";
-          environment = env // {
+          environment = cfg.environment // {
             # Unlike `rails server`, puma does not create tmp/pids
             PIDFILE = "/run/dawarich-web/server.pid";
           };
