From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pnpm-fixup-state-db: format using biome
Date: Thu, 24 Dec 2026 15:59:00 +0000
Message-ID: <606962.patch.1da155f161b1@nixpkgs.nixlore.dev>
In-Reply-To: <606962@nixpkgs.nixlore.dev>
References: <606962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606962/commits/1da155f161b1809dada2b8079c2e72e2e62b3bf1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224155900.buMKaOoj_R2va_dXuZmGe3Eo7eZw_Wtnj4JvP0MHJ0o@z>

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 0bf1438061e134f6d8574b8fbe6c52660eb9615b)
---
 .../pn/pnpm-fixup-state-db/src/index.ts       | 54 +++++++++----------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts b/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
index 648af50f3545..e989c72f88ca 100644
--- a/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
@@ -1,20 +1,20 @@
 #!/usr/bin/env node
-import { packForStorage, StoreIndex } from '@pnpm/store.index';
+import { packForStorage, StoreIndex } from '@pnpm/store.index'
 
 interface FileMetadata {
-    checkedAt: number;
+  checkedAt: number
 }
 
 interface Metadata {
-    files: Map<string, FileMetadata>;
+  files: Map<string, FileMetadata>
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
@@ -23,39 +23,39 @@ function packToShared (data: unknown): Uint8Array {
 }
 
 const main = () => {
-  const storePath = process.argv[2];
-  const index = new StoreIndex(storePath);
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
