From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: ignore IMMICH_CONFIG_IGNORE_DB for config overrides
Date: Sun, 27 Dec 2026 18:57:57 +0000
Message-ID: <608172.patch.0f46b4495101@nixpkgs.nixlore.dev>
In-Reply-To: <608172@nixpkgs.nixlore.dev>
References: <608172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608172/commits/0f46b4495101c8f1a4e81c4d55ca36b75587937b
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immich considers this environment to be setting `ignore.db` in the
config and throws a warning because it does not exist.
This commit fixes that by explicitly ignoring it for overrides.

Fixes #607910
---
 .../0001-add-config-ignore-db-env.patch       | 32 ++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch b/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch
index 2aa58f637b38..b26435c6bedf 100644
--- a/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch
+++ b/pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch
@@ -1,3 +1,15 @@
+diff --git a/server/src/constants.ts b/server/src/constants.ts
+index a80883036..545f2d1c1 100644
+--- a/server/src/constants.ts
++++ b/server/src/constants.ts
+@@ -66,6 +66,7 @@ export const IWorker = 'IWorker';
+ 
+ export const CONFIG_ENV_PREFIX = 'IMMICH_CONFIG_';
+ export const CONFIG_FILE_ENV = 'IMMICH_CONFIG_FILE';
++export const CONFIG_IGNORE_DB_ENV = 'IMMICH_CONFIG_IGNORE_DB';
+ export const CONFIG_SECRET_KEYS = new Set([
+   'oauth.clientSecret',
+   'notifications.smtp.transport.password',
 diff --git a/server/src/dtos/env.dto.ts b/server/src/dtos/env.dto.ts
 index d5275c14c..f7c12c3a6 100644
 --- a/server/src/dtos/env.dto.ts
@@ -11,9 +23,18 @@ index d5275c14c..f7c12c3a6 100644
      IMMICH_HELMET_FILE: z.string().optional(),
      IMMICH_ENV: ImmichEnvironmentSchema.optional(),
 diff --git a/server/src/repositories/config.repository.ts b/server/src/repositories/config.repository.ts
-index fe451eaab..e6f28898b 100644
+index fe451eaab..7ed9db417 100644
 --- a/server/src/repositories/config.repository.ts
 +++ b/server/src/repositories/config.repository.ts
+@@ -9,7 +9,7 @@ import { CLS_ID, ClsModuleOptions } from 'nestjs-cls';
+ import { OpenTelemetryModuleOptions } from 'nestjs-otel/lib/interfaces/index.js';
+ import { existsSync, readFileSync } from 'node:fs';
+ import { join } from 'node:path';
+-import { CONFIG_ENV_PREFIX, CONFIG_FILE_ENV, DEPRECATED_CONFIG_VARIABLES, IWorker, citiesFile } from 'src/constants.js';
++import { CONFIG_ENV_PREFIX, CONFIG_FILE_ENV, CONFIG_IGNORE_DB_ENV, DEPRECATED_CONFIG_VARIABLES, IWorker, citiesFile } from 'src/constants.js';
+ import { Telemetry } from 'src/decorators.js';
+ import { EnvSchema } from 'src/dtos/env.dto.js';
+ import {
 @@ -30,6 +30,7 @@ export interface EnvData {
    port: number;
    environment: ImmichEnvironment;
@@ -30,6 +51,15 @@ index fe451eaab..e6f28898b 100644
      configOverrides,
      deprecatedConfigVariables,
      logLevel: dto.IMMICH_CONFIG_LOGGING_LEVEL,
+@@ -423,7 +425,7 @@ const getConfigOverrides = () => {
+   }
+ 
+   for (const [name, value] of Object.entries(process.env)) {
+-    if (name.startsWith(CONFIG_ENV_PREFIX) && name !== CONFIG_FILE_ENV && value) {
++    if (name.startsWith(CONFIG_ENV_PREFIX) && name !== CONFIG_FILE_ENV && name !== CONFIG_IGNORE_DB_ENV && value) {
+       configOverrides[name] = value;
+     }
+   }
 diff --git a/server/src/services/system-config.service.ts b/server/src/services/system-config.service.ts
 index 89c3f8a42..8174e2fb3 100644
 --- a/server/src/services/system-config.service.ts
