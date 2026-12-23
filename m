From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs{,-frontend,-yhub-server,-collaboration-server}: 6.1.1 -> 6.2.0
Date: Wed, 23 Dec 2026 15:21:03 +0000
Message-ID: <606513.patch.9c73ae7cacf3@nixpkgs.nixlore.dev>
In-Reply-To: <606513@nixpkgs.nixlore.dev>
References: <606513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606513/commits/9c73ae7cacf3ec867ced58926413e2a60d843492
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/suitenumerique/docs/releases/tag/v6.2.0
(cherry picked from commit 4099fabaaf64ea51046ed3e90e385b5f53f589b8)
---
 .../package.nix                               |  6 ++--
 .../la/lasuite-docs-frontend/package.nix      |  6 ++--
 ...tion-without-postgres-conf-parameter.patch | 36 +++++++++----------
 .../disable-db-creation.patch                 |  6 ++--
 .../la/lasuite-docs-yhub-server/package.nix   | 13 ++++---
 pkgs/by-name/la/lasuite-docs/package.nix      |  6 ++--
 6 files changed, 38 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
index fe6d4a6011ec..5087478798d1 100644
--- a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
@@ -13,20 +13,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-collaboration-server";
-  version = "6.1.1";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dWVDTuvg/JRPCCLFJyVFO2997nR2tjPdSoj19qJCGJE=";
+    hash = "sha256-k4+9Hn1vYfmrViudpJtNYCuu7NETK8Z3mwW9QsQZrxE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/frontend/yarn.lock";
-    hash = "sha256-z7AW5N1Qkz+YU7wawp1C+sAWggVtEDe5LnrN746wKHc=";
+    hash = "sha256-dKoColTdI5XDBJbgOAWQ4R56SH4GoksU5L8ZK5tOTl4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
index 1d66086322ec..9be6d055b2dd 100644
--- a/pkgs/by-name/la/lasuite-docs-frontend/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
@@ -12,20 +12,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-frontend";
-  version = "6.1.1";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dWVDTuvg/JRPCCLFJyVFO2997nR2tjPdSoj19qJCGJE=";
+    hash = "sha256-k4+9Hn1vYfmrViudpJtNYCuu7NETK8Z3mwW9QsQZrxE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/frontend/yarn.lock";
-    hash = "sha256-z7AW5N1Qkz+YU7wawp1C+sAWggVtEDe5LnrN746wKHc=";
+    hash = "sha256-dKoColTdI5XDBJbgOAWQ4R56SH4GoksU5L8ZK5tOTl4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/allow-db-configuration-without-postgres-conf-parameter.patch b/pkgs/by-name/la/lasuite-docs-yhub-server/allow-db-configuration-without-postgres-conf-parameter.patch
index ac7ce6d14431..7c3b09a44f87 100644
--- a/pkgs/by-name/la/lasuite-docs-yhub-server/allow-db-configuration-without-postgres-conf-parameter.patch
+++ b/pkgs/by-name/la/lasuite-docs-yhub-server/allow-db-configuration-without-postgres-conf-parameter.patch
@@ -1,4 +1,4 @@
-From 0fbe7195f5fbcc21bc4ff7c557301cbd17462696 Mon Sep 17 00:00:00 2001
+From b2aba7d86f9388811fca333bb72783b68264118c Mon Sep 17 00:00:00 2001
 From: Maximilian Bosch <maximilian@mbosch.me>
 Date: Sun, 25 Oct 2026 18:05:42 +0100
 Subject: [PATCH] Allow DB configuration without `postgres` conf parameter
@@ -19,10 +19,10 @@ Co-authored-by: networkException <git@nwex.de>
  6 files changed, 29 insertions(+), 14 deletions(-)
 
 diff --git a/README.md b/README.md
-index 4c4a403..b71c442 100644
+index 044e47b..cf62bd0 100644
 --- a/README.md
 +++ b/README.md
-@@ -198,6 +198,9 @@ S3_YHUB_BUCKET=yhub               # Bucket for document storage
+@@ -200,6 +200,9 @@ S3_YHUB_BUCKET=yhub               # Bucket for document storage
  POSTGRES=postgres://user:pass@localhost:5432/yhub
  ```
  
@@ -33,10 +33,10 @@ index 4c4a403..b71c442 100644
  
  ```bash
 diff --git a/bin/conf.js b/bin/conf.js
-index 930d35e..0308a21 100644
+index 9cf7597..d3b1cc7 100644
 --- a/bin/conf.js
 +++ b/bin/conf.js
-@@ -38,7 +38,11 @@ export const conf = {
+@@ -50,7 +50,11 @@ export const conf = {
      taskDebounce: number.parseInt(env.getConf('redis-task-debounce') || '10000'),
      minMessageLifetime: number.parseInt(env.getConf('redis-min-message-lifetime') || '60000')
    },
@@ -46,9 +46,9 @@ index 930d35e..0308a21 100644
 +  // i.e. PGHOST et al.. This is relevant for advanced use-cases such as connection
 +  // via UNIX domain-socket.
 +  postgres: env.getConf('postgres') ?? undefined,
-   persistence: bucket == null
-     ? []
-     : [
+   auth: createAuthPlugin({
+     // Open demo server: the userid is taken straight from the connection
+     // string (e.g. ws://host/ws/:org/:docid?userid=alice). Attributions are
 diff --git a/bin/init-db.js b/bin/init-db.js
 index 0ee6d57..b27bf66 100755
 --- a/bin/init-db.js
@@ -84,20 +84,20 @@ index 0ee6d57..b27bf66 100755
  
  // Initialize S3 buckets
 diff --git a/src/index.js b/src/index.js
-index 2969d77..a3b56c4 100644
+index 626f8b9..0b1bf64 100644
 --- a/src/index.js
 +++ b/src/index.js
-@@ -581,9 +581,6 @@ export class YHub {
-  */
- export const createYHub = async conf => {
-   t.$config.expect(conf)
+@@ -616,9 +616,6 @@ export const createYHub = async conf => {
+   // with the bare AuthPlugin, a server would treat every caller as anonymous and answer every
+   // route with a 500 - it's a missing setting
+   if (conf.server != null && conf.auth == null) throw new Error('conf.server requires conf.auth - build it with createAuthPlugin')
 -  // parsed here, before the redis client sees the url: node's ERR_INVALID_URL carries the
 -  // offending string - password included - in `err.input`, which pino copies onto the log record
 -  const postgres = describeUrl(conf.postgres)
    const redis = describeUrl(conf.redis.url)
    // sanitize conf
    if (conf.server) {
-@@ -602,7 +599,7 @@ export const createYHub = async conf => {
+@@ -636,7 +633,7 @@ export const createYHub = async conf => {
    }
    log.info({
      redisPrefix: conf.redis.prefix,
@@ -107,7 +107,7 @@ index 2969d77..a3b56c4 100644
      pluginCount: conf.persistence.length,
      workerConcurrency: conf.worker?.taskConcurrency ?? null,
 diff --git a/src/persistence.js b/src/persistence.js
-index 78bf742..81421da 100644
+index 7e16811..df4eed8 100644
 --- a/src/persistence.js
 +++ b/src/persistence.js
 @@ -17,19 +17,27 @@ import { logger, describeUrl } from './logger.js'
@@ -144,10 +144,10 @@ index 78bf742..81421da 100644
    return new Persistence(sql, plugins)
  }
 diff --git a/src/types.js b/src/types.js
-index 90e4704..6cfdb6f 100644
+index 035e5ef..550f766 100644
 --- a/src/types.js
 +++ b/src/types.js
-@@ -614,7 +614,7 @@ export const $config = s.$object({
+@@ -641,7 +641,7 @@ export const $config = s.$object({
       */
      socket: /** @type {s.$Optional<s.Schema<import('@redis/client').RedisClientOptions['socket']>>} */ (s.$any.optional)
    }),
@@ -157,5 +157,5 @@ index 90e4704..6cfdb6f 100644
     * Options passed to the postgres.js client, spread over yhub's `{ connect_timeout: 60 }` - e.g.
     * `{ max: 20, idle_timeout: 60, connection: { statement_timeout: 30000 } }`. See API.md.
 -- 
-2.56.0
+2.56.1
 
diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/disable-db-creation.patch b/pkgs/by-name/la/lasuite-docs-yhub-server/disable-db-creation.patch
index b9c20be6170f..bdaff1e77635 100644
--- a/pkgs/by-name/la/lasuite-docs-yhub-server/disable-db-creation.patch
+++ b/pkgs/by-name/la/lasuite-docs-yhub-server/disable-db-creation.patch
@@ -1,8 +1,8 @@
 diff --git a/bin/init-db.js b/bin/init-db.js
-index b27bf66..d052858 100755
+index b27bf66..51415aa 100755
 --- a/bin/init-db.js
 +++ b/bin/init-db.js
-@@ -102,35 +102,37 @@ const initTables = async sql => {
+@@ -102,35 +102,35 @@ const initTables = async sql => {
   * @param {string} postgresUrl - postgres://username:password@host:port/database
   */
  async function init (postgresUrl) {
@@ -35,8 +35,6 @@ index b27bf66..d052858 100755
 -      await adminSql.end({ timeout: 5 })
 -    }
 -  }
-+  // NOTE: We disable the following as accessing "postgres.pg_database" might not always
-+  //       be possible. When using createLocally this will be ensured by the module.
 +  // log.info({ postgres: postgresUrl ? describeUrl(postgresUrl) : 'configured from env' }, 'initializing database')
 +  // // Extract database from URL path
 +  // const database = new URL(postgresUrl).pathname.slice(1)
diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
index 2504e4f84751..d652a1485602 100644
--- a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-yhub-server";
-  version = "6.1.1";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dWVDTuvg/JRPCCLFJyVFO2997nR2tjPdSoj19qJCGJE=";
+    hash = "sha256-k4+9Hn1vYfmrViudpJtNYCuu7NETK8Z3mwW9QsQZrxE=";
   };
 
   strictDeps = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/yhub-server/yarn.lock";
-    hash = "sha256-UyrS9tenQQWsYXOh9pZS3Oj6zd7jo+mN32ox1H+7Y9I=";
+    hash = "sha256-irRZQ00Sv84Y8RDqtFq9KOACioWVRIC9pbwJskLhYhU=";
   };
 
   nativeBuildInputs = [
@@ -57,7 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
       cp -r dist node_modules $out/lib
 
       pushd $out/lib/node_modules/@y/hub
-      ${lib.concatStringsSep "\n" (map (patch: "patch --strip=1 -i ${patch}") yhubPatches)}
+      ${lib.concatStringsSep "\n" (
+        map (patch: ''
+          echo Applying patch ${patch}
+          patch --strip=1 -i ${patch}
+        '') yhubPatches
+      )}
       popd
 
       makeWrapper ${lib.getExe nodejs} "$out/bin/yhub-server" \
diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index ace3e1e9d3c9..6a8fae5ebd9e 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -11,12 +11,12 @@
   yarnConfigHook,
 }:
 let
-  version = "6.1.1";
+  version = "6.2.0";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-dWVDTuvg/JRPCCLFJyVFO2997nR2tjPdSoj19qJCGJE=";
+    hash = "sha256-k4+9Hn1vYfmrViudpJtNYCuu7NETK8Z3mwW9QsQZrxE=";
   };
 
   mail-templates = stdenv.mkDerivation {
@@ -29,7 +29,7 @@ let
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/src/mail/yarn.lock";
-      hash = "sha256-cTlRkj5hplrYi+qzldd3JCdj6cZm41LrICAcmhla+Ms=";
+      hash = "sha256-QW6STXvojJRz/BWOyMUiyHD7bLVJNoLD3YCGBD5Qar8=";
     };
 
     nativeBuildInputs = [
