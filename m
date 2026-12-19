From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pnpm-fixup-state-db: implement fixup for pnpm 11 changes
Date: Sat, 19 Dec 2026 14:14:18 +0000
Message-ID: <604673.patch.4a50af3469cf@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673/commits/4a50af3469cf92c96599b331a7dde16337457e9b
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm 11.28.0 introduced a new flag in the store db:
https://github.com/pnpm/pnpm/commit/d44a0978a62c3ce5f13530e41a0a9a93be0b6a54

Let's drop it, but only for the current fetcherVersions. This fixup will
be disabled for future fetcherVersions due to the auxiliary changes in
this commit.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../node/fetch-pnpm-deps/default.nix          | 12 ++-
 .../pn/pnpm-fixup-state-db/package.nix        |  2 +-
 .../pn/pnpm-fixup-state-db/src/index.ts       | 81 ++++++++++++-------
 .../pnpm-fixup-state-db/src/package-lock.json | 23 +++++-
 .../pn/pnpm-fixup-state-db/src/package.json   | 10 ++-
 .../pn/pnpm-fixup-state-db/src/tsconfig.json  |  2 +-
 .../pn/pnpm-fixup-state-db/src/workarounds.ts | 22 +++++
 .../test/pnpm/pnpm-fixup-state-db/default.nix |  5 ++
 8 files changed, 120 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/pn/pnpm-fixup-state-db/src/workarounds.ts

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 7f8b7859ba29..40537a0f90f5 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -94,6 +94,11 @@ in
           impureEnvVars =
             lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ] ++ args.impureEnvVars or [ ];
 
+          env = {
+            NIXPKGS_PNPM_FETCHER_VERSION = fetcherVersion;
+          }
+          // args.env or { };
+
           installPhase = ''
             runHook preInstall
 
@@ -115,6 +120,7 @@ in
 
             pushd "$HOME"
             pnpmVersion=$(pnpm --version)
+            export NIXPKGS_PNPM_VERSION="$pnpmVersion"
 
             if versionAtLeast "$pnpmVersion" "11"; then
               # pnpm 11 uses a different mechanism to manage package manager versions
@@ -139,7 +145,7 @@ in
             # Run any additional pnpm configuration commands that users provide.
             ${prePnpmInstall}
 
-            if [[ ${toString fetcherVersion} -ge 5 ]]; then
+            if [[ "$NIXPKGS_PNPM_FETCHER_VERSION" -ge 5 ]]; then
               # The virtual store is a derived installation artifact. Keep it
               # outside the content-addressable store archived by this fetcher.
               virtualStorePath=$(mktemp -d)
@@ -174,7 +180,7 @@ in
                 "''${installFlagsArray[@]}"
 
             # Record the fetcherVersion in the output for introspection.
-            echo ${toString fetcherVersion} > $out/.fetcher-version
+            echo "$NIXPKGS_PNPM_FETCHER_VERSION" > $out/.fetcher-version
 
             runHook postInstall
           '';
@@ -193,7 +199,7 @@ in
               # Dump the SQLite database to a SQL text file for reproducibility.
               # SQLite's binary format is non-deterministic (version-valid-for number, etc),
               # so we store the logical contents as SQL statements and reconstruct during build.
-              if [[ ${toString fetcherVersion} -ge 4 ]]; then
+              if [[ "$NIXPKGS_PNPM_FETCHER_VERSION" -ge 4 ]]; then
                 sqlite3 "$storePath/v11/index.db" .dump > "$storePath/v11/index.db.sql"
                 rm "$storePath/v11/index.db"
                 ${lib.optionalString (lib.versionAtLeast sqlite.version "3.53.0") ''
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix b/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix
index 2bfc32c31d73..3dc0425e97fa 100644
--- a/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix
@@ -14,7 +14,7 @@ buildNpmPackage {
   nodejs = nodejs-slim;
   nativeBuildInputs = lib.optional (builtins.hasAttr "npm" nodejs-slim) nodejs-slim.npm;
 
-  npmDepsHash = "sha256-um6a4pEtPtdxHBRq9g5ZW20wIQAMjWJ3qF96XuxJg8o=";
+  npmDepsHash = "sha256-mjpq8SF74oprMYaOpdeAesB2FHCZxqXccLxwzBPu2TY=";
 
   postInstall = ''
     makeWrapper ${lib.getExe nodejs-slim} $out/bin/pnpm-fixup-state-db \
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts b/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
index 648af50f3545..74bd088076e1 100644
--- a/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
@@ -1,20 +1,36 @@
 #!/usr/bin/env node
-import { packForStorage, StoreIndex } from '@pnpm/store.index';
+import { packForStorage, StoreIndex } from '@pnpm/store.index'
+import { applyGypfileWorkaround } from './workarounds.js'
 
-interface FileMetadata {
-    checkedAt: number;
+export interface FileMetadata {
+  checkedAt: number
 }
 
-interface Metadata {
-    files: Map<string, FileMetadata>;
+export interface Manifest {
+  gypfile?: boolean
+}
+
+export interface Metadata {
+  files: Map<string, FileMetadata>
+  manifest?: Manifest
+  requiresPrepare?: boolean
+  tarIntegrity?: string
+}
+
+function requireEnv(name: string) {
+  const value = process.env[name]
+  if (!value) {
+    throw new Error(`Environment variable ${name} is required.`)
+  }
+  return value
 }
 
 function validateMetadata(data: unknown): data is Metadata {
-    return (data as Metadata).files instanceof Map;
+  return (data as Metadata).files instanceof Map
 }
 
 // from https://github.com/pnpm/pnpm/blob/52ee08aad4fcc0dfb92bc35cc5aaf3d07f8f3246/worker/src/start.ts#L235
-function packToShared (data: unknown): Uint8Array {
+function packToShared(data: unknown): Uint8Array {
   const packed = packForStorage(data)
   const shared = new SharedArrayBuffer(packed.byteLength)
   const view = new Uint8Array(shared)
@@ -23,39 +39,46 @@ function packToShared (data: unknown): Uint8Array {
 }
 
 const main = () => {
-  const storePath = process.argv[2];
-  const index = new StoreIndex(storePath);
+  const pnpmVersion = requireEnv('NIXPKGS_PNPM_VERSION')
+  const fetcherVersion = parseInt(
+    requireEnv('NIXPKGS_PNPM_FETCHER_VERSION'),
+    10,
+  )
+
+  const storePath = process.argv[2]
+  const index = new StoreIndex(storePath)
 
-  const newEntries = [] as Parameters<StoreIndex["setRawMany"]>[0]
+  const newEntries = [] as Parameters<StoreIndex['setRawMany']>[0]
 
   for (const [key, data] of index.entries()) {
-    console.debug(`Mapping ${key}...`);
+    console.debug(`Mapping ${key}...`)
     if (!validateMetadata(data)) {
-        console.debug(`Data of ${key}:`, data);
-        throw new Error(`Failed to read data for ${key}`);
+      console.debug(`Data of ${key}:`, data)
+      throw new Error(`Failed to read data for ${key}`)
     }
-    const newFiles = new Map<string, FileMetadata>();
+    const newFiles = new Map<string, FileMetadata>()
     for (const [path, metadata] of data.files.entries()) {
-        newFiles.set(path, {
-            ...metadata,
-            checkedAt: 0,
-        });
+      newFiles.set(path, {
+        ...metadata,
+        checkedAt: 0,
+      })
     }
+    applyGypfileWorkaround(fetcherVersion, pnpmVersion, data)
     newEntries.push({
-        key,
-        buffer: packToShared({
-            ...data,
-            files: newFiles,
-        } as Metadata)
-    });
+      key,
+      buffer: packToShared({
+        ...data,
+        files: newFiles,
+      } as Metadata),
+    })
   }
 
   // As pnpm is highly parallelized, the order of the data in the database is random. Therefore, we need to sort our changed data and replace all data in the database
-  const sortedEntries = newEntries.sort((a, b) => a.key > b.key ? 1 : -1);
+  const sortedEntries = newEntries.sort((a, b) => (a.key > b.key ? 1 : -1))
 
   // Delete all entries and add them in a deterministic order
-  index.deleteMany(sortedEntries.map(m => m.key));
-  index.setRawMany(sortedEntries);
-};
+  index.deleteMany(sortedEntries.map((m) => m.key))
+  index.setRawMany(sortedEntries)
+}
 
-main();
+main()
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/package-lock.json b/pkgs/by-name/pn/pnpm-fixup-state-db/src/package-lock.json
index 0e0a14c8b47c..b6737f3135c7 100644
--- a/pkgs/by-name/pn/pnpm-fixup-state-db/src/package-lock.json
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/package-lock.json
@@ -9,10 +9,12 @@
       "version": "0.0.0",
       "license": "MIT",
       "dependencies": {
-        "@pnpm/store.index": "^1100.0.0"
+        "@pnpm/store.index": "^1100.0.0",
+        "semver": "^7.8.6"
       },
       "devDependencies": {
         "@types/node": "^25.6.0",
+        "@types/semver": "^7.8.0",
         "typescript": "^6.0.3"
       }
     },
@@ -119,6 +121,13 @@
         "undici-types": "~7.19.0"
       }
     },
+    "node_modules/@types/semver": {
+      "version": "7.8.0",
+      "resolved": "https://registry.npmjs.org/@types/semver/-/semver-7.8.0.tgz",
+      "integrity": "sha512-1mAINjtQCXXeLkJ9ehXkwOcBpqtLxiVtKhpUf83DdRNdQKV0iXZpaHYqRr7nj+wvxuJzoAmAwXI+sCNMv1CzLQ==",
+      "dev": true,
+      "license": "MIT"
+    },
     "node_modules/detect-libc": {
       "version": "2.1.2",
       "resolved": "https://registry.npmjs.org/detect-libc/-/detect-libc-2.1.2.tgz",
@@ -175,6 +184,18 @@
         "node-gyp-build-optional-packages-test": "build-test.js"
       }
     },
+    "node_modules/semver": {
+      "version": "7.8.6",
+      "resolved": "https://registry.npmjs.org/semver/-/semver-7.8.6.tgz",
+      "integrity": "sha512-9lpSSU4Mly3mrtruwLs1eLK6+gzbzqeBFwRNjIjE+9LuDpWdYctrQlQ3ej1Ilgi7gknpsTRnPoLP8DpCHqHIJw==",
+      "license": "ISC",
+      "bin": {
+        "semver": "bin/semver.js"
+      },
+      "engines": {
+        "node": ">=10"
+      }
+    },
     "node_modules/typescript": {
       "version": "6.0.3",
       "resolved": "https://registry.npmjs.org/typescript/-/typescript-6.0.3.tgz",
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/package.json b/pkgs/by-name/pn/pnpm-fixup-state-db/src/package.json
index 17da52cd5e9e..cd2378ef38f5 100644
--- a/pkgs/by-name/pn/pnpm-fixup-state-db/src/package.json
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/package.json
@@ -7,13 +7,19 @@
   "type": "module",
   "main": "index.js",
   "dependencies": {
-    "@pnpm/store.index": "^1100.0.0"
+    "@pnpm/store.index": "^1100.0.0",
+    "semver": "^7.8.6"
   },
   "devDependencies": {
     "@types/node": "^25.6.0",
+    "@types/semver": "^7.8.0",
     "typescript": "^6.0.3"
   },
   "scripts": {
     "build": "tsc"
-  }
+  },
+  "files": [
+    "index.js",
+    "workarounds.js"
+  ]
 }
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/tsconfig.json b/pkgs/by-name/pn/pnpm-fixup-state-db/src/tsconfig.json
index 55cc552808e3..8f224ef687e8 100644
--- a/pkgs/by-name/pn/pnpm-fixup-state-db/src/tsconfig.json
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/tsconfig.json
@@ -6,5 +6,5 @@
     "types": ["node"],
     "strict": true
   },
-  "include": ["index.ts"]
+  "include": ["index.ts", "workarounds.ts"]
 }
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/workarounds.ts b/pkgs/by-name/pn/pnpm-fixup-state-db/src/workarounds.ts
new file mode 100644
index 000000000000..8817632db09b
--- /dev/null
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/workarounds.ts
@@ -0,0 +1,22 @@
+import { satisfies } from 'semver'
+import type { Metadata } from './index.js'
+
+export function applyGypfileWorkaround(
+  fetcherVersion: number,
+  pnpmVersion: string,
+  data: Metadata,
+) {
+  if (fetcherVersion >= 6) {
+    // Do not apply workaround for future fetcher versions
+    return
+  }
+  if (!satisfies(pnpmVersion, '>=11.28.0 <12.0.0')) {
+    // See https://github.com/pnpm/pnpm/commit/d44a0978a62c3ce5f13530e41a0a9a93be0b6a54
+    return
+  }
+  // this is either not present or a boolean. Check for undefined specifically
+  if (data.manifest?.gypfile === undefined) {
+    return
+  }
+  delete data.manifest.gypfile
+}
diff --git a/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
index ac30f9a392be..cece227fe838 100644
--- a/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
+++ b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
@@ -14,6 +14,11 @@ testers.runCommand {
   script = ''
     install -Dm644 ${./index.db} ./store/index.db
 
+    # Set arbitrary versions as this basic test shouldn't touch any workarounds
+    # for later versions
+    export NIXPKGS_PNPM_VERSION=11.0.0
+    export NIXPKGS_PNPM_FETCHER_VERSION=0
+
     pnpm-fixup-state-db ./store
 
     sqlite3 ./store/index.db .dump > $out
