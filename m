From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] immich: support ignoring config from database
Date: Sun, 11 Jan 2026 05:18:34 +0000
Message-ID: <478929.patch.c5436604d154@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/c5436604d154bd3e07fa4d4fb5ee03d05c2e606f
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix    |  10 ++
 .../0001-add-config-ignore-db-env.patch       | 111 ++++++++++++++++++
 pkgs/by-name/im/immich/package.nix            |   5 +
 3 files changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index b4d663f44ceb..84b09923ef8e 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -218,6 +218,15 @@ in
         };
       };
     };
+    ignoreDBConfig = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Force declarative configuration via {option}`services.immich.settings`.
+        When true, the settings stored in the database are ignored
+        and editing settings via the web UI is disabled.
+      '';
+    };
 
     machine-learning = {
       enable =
@@ -426,6 +435,7 @@ in
           if cfg.machine-learning.host == "" then "localhost" else cfg.machine-learning.host
         }:${toString cfg.machine-learning.port}";
         IMMICH_CONFIG_FILE = "/run/immich/config.json";
+        IMMICH_CONFIG_IGNORE_DB = lib.boolToString cfg.ignoreDBConfig;
       };
 
     services.immich.machine-learning.environment = {
diff --git a/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch b/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch
new file mode 100644
index 000000000000..2aa58f637b38
--- /dev/null
+++ b/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch
@@ -0,0 +1,111 @@
+diff --git a/server/src/dtos/env.dto.ts b/server/src/dtos/env.dto.ts
+index d5275c14c..f7c12c3a6 100644
+--- a/server/src/dtos/env.dto.ts
++++ b/server/src/dtos/env.dto.ts
+@@ -43,6 +43,7 @@ export const EnvSchema = z
+     IMMICH_BUILD_IMAGE: z.string().optional(),
+     IMMICH_BUILD_IMAGE_URL: z.string().optional(),
+     IMMICH_CONFIG_FILE: z.string().optional(),
++    IMMICH_CONFIG_IGNORE_DB: stringBool.optional(),
+     IMMICH_CONFIG_LOGGING_LEVEL: LogLevelSchema.optional(),
+     IMMICH_HELMET_FILE: z.string().optional(),
+     IMMICH_ENV: ImmichEnvironmentSchema.optional(),
+diff --git a/server/src/repositories/config.repository.ts b/server/src/repositories/config.repository.ts
+index fe451eaab..e6f28898b 100644
+--- a/server/src/repositories/config.repository.ts
++++ b/server/src/repositories/config.repository.ts
+@@ -30,6 +30,7 @@ export interface EnvData {
+   port: number;
+   environment: ImmichEnvironment;
+   configFile?: string;
++  configIgnoreDb: boolean;
+   configOverrides: Record<string, string>;
+   deprecatedConfigVariables: { name: string; replacement: string }[];
+   logLevel?: LogLevel;
+@@ -287,6 +288,7 @@ const getEnv = (): EnvData => {
+     port: dto.IMMICH_PORT || 2283,
+     environment,
+     configFile: dto.IMMICH_CONFIG_FILE,
++    configIgnoreDb: dto.IMMICH_CONFIG_IGNORE_DB ?? false,
+     configOverrides,
+     deprecatedConfigVariables,
+     logLevel: dto.IMMICH_CONFIG_LOGGING_LEVEL,
+diff --git a/server/src/services/system-config.service.ts b/server/src/services/system-config.service.ts
+index 89c3f8a42..8174e2fb3 100644
+--- a/server/src/services/system-config.service.ts
++++ b/server/src/services/system-config.service.ts
+@@ -47,13 +47,14 @@ export class SystemConfigService extends BaseService {
+   }
+ 
+   async getAdminConfigFields(): Promise<AdminConfigFieldDto[]> {
++    const { configIgnoreDb } = this.configRepository.getEnv();
+     const { config, fields } = await this.getResolvedConfig({ withCache: false });
+     return configFields.map(({ key }) => ({
+       key,
+       envName: getConfigEnvName(key),
+       value: get(config, key),
+       sources: fields[key].sources,
+-      isEditable: !isLocked(fields[key]),
++      isEditable: !configIgnoreDb && !isLocked(fields[key]),
+     }));
+   }
+ 
+@@ -94,6 +95,13 @@ export class SystemConfigService extends BaseService {
+   }
+ 
+   async updateAdminConfig(dto: AdminConfigDto): Promise<AdminConfigDto> {
++    const { configIgnoreDb } = this.configRepository.getEnv();
++    if (configIgnoreDb) {
++      throw new BadRequestException(
++        `Cannot update properties because database config is ignored`,
++      );
++    }
++
+     const { config: oldConfig, fields } = await this.getResolvedConfig({ withCache: false });
+ 
+     const lockedChanges = configFields
+diff --git a/server/src/utils/config.ts b/server/src/utils/config.ts
+index 81595d9a5..b20e04447 100644
+--- a/server/src/utils/config.ts
++++ b/server/src/utils/config.ts
+@@ -60,12 +60,13 @@ export const isLocked = ({ sources }: ConfigField) =>
+   ![ConfigSource.Default, ConfigSource.Database].includes(sources.at(-1)!.source);
+ 
+ export const updateConfig = async (repos: RepoDeps, newConfig: SystemConfig): Promise<SystemConfig> => {
+-  const { metadataRepo } = repos;
++  const { configRepo, metadataRepo } = repos;
++  const { configIgnoreDb } = configRepo.getEnv();
+   const { fields } = await getResolvedConfig(repos, { withCache: false });
+   // get the difference between the new config and the default config
+   const partialConfig: DeepPartial<SystemConfig> = {};
+   for (const { key: property } of configFields) {
+-    if (isLocked(fields[property])) {
++    if (configIgnoreDb || isLocked(fields[property])) {
+       const database = fields[property].sources.find(({ source }) => source === ConfigSource.Database);
+       if (database) {
+         set(partialConfig, property, database.value);
+@@ -104,17 +105,19 @@ const loadFromFile = async ({ metadataRepo, logger }: RepoDeps, filepath: string
+ 
+ const buildConfig = async (repos: RepoDeps) => {
+   const { configRepo, metadataRepo, logger } = repos;
+-  const { configFile, configOverrides } = configRepo.getEnv();
++  const { configFile, configIgnoreDb, configOverrides } = configRepo.getEnv();
+ 
+   const rawConfig = cloneDeep(defaults);
+   const fields = Object.fromEntries(
+     configFields.map(({ key }) => [key, { sources: [{ source: ConfigSource.Default, value: get(defaults, key) }] }]),
+   );
+ 
+-  const databaseConfig = await metadataRepo.get(SystemMetadataKey.SystemConfig);
+-  const databaseErrors = mergeLayer(repos, rawConfig, fields, databaseConfig, ConfigSource.Database);
+-  if (databaseErrors.length > 0) {
+-    logger.warn(['Ignoring invalid database config:', ...databaseErrors].join('\n'));
++  if (!configIgnoreDb) {
++    const databaseConfig = await metadataRepo.get(SystemMetadataKey.SystemConfig);
++    const databaseErrors = mergeLayer(repos, rawConfig, fields, databaseConfig, ConfigSource.Database);
++    if (databaseErrors.length > 0) {
++      logger.warn(['Ignoring invalid database config:', ...databaseErrors].join('\n'));
++    }
+   }
+ 
+   if (configFile) {
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 3ccccc26331d..8ae500958686 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -143,6 +143,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AgCk9zjWUhJfFvw5TWCcPWQlW6/LdRJbLNWKEvYTqTg=";
   };
 
+  patches = [
+    # Add env var to disable the database config layer
+    ./0001-add-config-ignore-db-env.patch
+  ];
+
   postPatch = ''
     substituteInPlace server/src/services/database-backup.service.ts \
       --replace-fail '`/usr/lib/postgresql/''${databaseMajorVersion}/bin/''${bin}`' '`''${bin}`'
