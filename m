From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: rename IMMICH_CONFIG_IGNORE_DB to IMMICH_IGNORE_DB_CONFIG
Date: Sun, 27 Dec 2026 18:57:57 +0000
Message-ID: <608172.patch.064218c8fee1@nixpkgs.nixlore.dev>
In-Reply-To: <608172@nixpkgs.nixlore.dev>
References: <608172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608172/commits/064218c8fee1e5f2f6100a042d1a4d45b4f04985
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immich considered this environment variable to be setting `ignore.db`
in the config and throws a warning because that does not exist.
This commit fixes that by renaming the env var, so that it no longer
starts with `IMMICH_CONFIG_`.

Fixes #607910
---
 nixos/modules/services/web-apps/immich.nix     |  2 +-
 .../immich/0001-add-config-ignore-db-env.patch | 18 +++++++++---------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 84b09923ef8e..b385ebc95a63 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -435,7 +435,7 @@ in
           if cfg.machine-learning.host == "" then "localhost" else cfg.machine-learning.host
         }:${toString cfg.machine-learning.port}";
         IMMICH_CONFIG_FILE = "/run/immich/config.json";
-        IMMICH_CONFIG_IGNORE_DB = lib.boolToString cfg.ignoreDBConfig;
+        IMMICH_IGNORE_DB_CONFIG = lib.boolToString cfg.ignoreDBConfig;
       };
 
     services.immich.machine-learning.environment = {
diff --git a/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch b/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch
index 2aa58f637b38..54bb8900a800 100644
--- a/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch
+++ b/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch
@@ -1,17 +1,17 @@
 diff --git a/server/src/dtos/env.dto.ts b/server/src/dtos/env.dto.ts
-index d5275c14c..f7c12c3a6 100644
+index d5275c14c..9ee5599ff 100644
 --- a/server/src/dtos/env.dto.ts
 +++ b/server/src/dtos/env.dto.ts
-@@ -43,6 +43,7 @@ export const EnvSchema = z
-     IMMICH_BUILD_IMAGE: z.string().optional(),
-     IMMICH_BUILD_IMAGE_URL: z.string().optional(),
-     IMMICH_CONFIG_FILE: z.string().optional(),
-+    IMMICH_CONFIG_IGNORE_DB: stringBool.optional(),
-     IMMICH_CONFIG_LOGGING_LEVEL: LogLevelSchema.optional(),
+@@ -47,6 +47,7 @@ export const EnvSchema = z
      IMMICH_HELMET_FILE: z.string().optional(),
      IMMICH_ENV: ImmichEnvironmentSchema.optional(),
+     IMMICH_HOST: z.string().optional(),
++    IMMICH_IGNORE_DB_CONFIG: stringBool.optional(),
+     IMMICH_IGNORE_MOUNT_CHECK_ERRORS: stringBool.optional(),
+     IMMICH_LOG_LEVEL: LogLevelSchema.optional(),
+     IMMICH_LOG_FORMAT: LogFormatSchema.optional(),
 diff --git a/server/src/repositories/config.repository.ts b/server/src/repositories/config.repository.ts
-index fe451eaab..e6f28898b 100644
+index fe451eaab..17d633a9b 100644
 --- a/server/src/repositories/config.repository.ts
 +++ b/server/src/repositories/config.repository.ts
 @@ -30,6 +30,7 @@ export interface EnvData {
@@ -26,7 +26,7 @@ index fe451eaab..e6f28898b 100644
      port: dto.IMMICH_PORT || 2283,
      environment,
      configFile: dto.IMMICH_CONFIG_FILE,
-+    configIgnoreDb: dto.IMMICH_CONFIG_IGNORE_DB ?? false,
++    configIgnoreDb: dto.IMMICH_IGNORE_DB_CONFIG ?? false,
      configOverrides,
      deprecatedConfigVariables,
      logLevel: dto.IMMICH_CONFIG_LOGGING_LEVEL,
