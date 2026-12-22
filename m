From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] notion-app: refactor darwin derivation
Date: Tue, 22 Dec 2026 18:41:48 +0000
Message-ID: <606056.patch.f2cf73470155@nixpkgs.nixlore.dev>
In-Reply-To: <606056@nixpkgs.nixlore.dev>
References: <606056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606056/commits/f2cf734701553cf394fb7c40da7748fe3499e9e9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222184148.anpkeErMfId2Vakm7767PYw-PcJWoIAwlhEHyi82Sz4@z>

Assisted-by: Antigravity (Gemini 4 Hydrogen High)
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../no/notion-app/darwin/jsconfig.json        |  9 +++
 pkgs/by-name/no/notion-app/darwin/package.nix | 43 +++++++++++
 pkgs/by-name/no/notion-app/darwin/source.json |  5 ++
 pkgs/by-name/no/notion-app/darwin/update.mjs  | 77 +++++++++++++++++++
 pkgs/by-name/no/notion-app/package.nix        | 43 +----------
 pkgs/by-name/no/notion-app/source.json        |  5 --
 .../no/notion-app/update/jsconfig.json        |  9 ---
 pkgs/by-name/no/notion-app/update/update.mjs  | 77 -------------------
 8 files changed, 135 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/by-name/no/notion-app/darwin/jsconfig.json
 create mode 100644 pkgs/by-name/no/notion-app/darwin/package.nix
 create mode 100644 pkgs/by-name/no/notion-app/darwin/source.json
 create mode 100755 pkgs/by-name/no/notion-app/darwin/update.mjs
 delete mode 100644 pkgs/by-name/no/notion-app/source.json
 delete mode 100644 pkgs/by-name/no/notion-app/update/jsconfig.json
 delete mode 100755 pkgs/by-name/no/notion-app/update/update.mjs

diff --git a/pkgs/by-name/no/notion-app/darwin/jsconfig.json b/pkgs/by-name/no/notion-app/darwin/jsconfig.json
new file mode 100644
index 000000000000..347a07fb3e23
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/darwin/jsconfig.json
@@ -0,0 +1,9 @@
+{
+  "compilerOptions": {
+    "allowJs": true,
+    "checkJs": true,
+    "module": "NodeNext",
+    "noEmit": true,
+    "strict": true
+  }
+}
diff --git a/pkgs/by-name/no/notion-app/darwin/package.nix b/pkgs/by-name/no/notion-app/darwin/package.nix
new file mode 100644
index 000000000000..2639ef320126
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/darwin/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+let
+  info = lib.importJSON ./source.json;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "notion-app";
+  version = info.version;
+
+  src = fetchurl { inherit (info) url hash; };
+
+  sourceRoot = ".";
+  nativeBuildInputs = [ unzip ];
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv Notion.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.mjs;
+
+  meta = {
+    description = "App to write, plan, collaborate, and get organised";
+    homepage = "https://www.notion.so/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+      pradyuman
+    ];
+    platforms = [
+      "aarch64-darwin"
+    ];
+    mainDarwinApp = "Notion.app";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/no/notion-app/darwin/source.json b/pkgs/by-name/no/notion-app/darwin/source.json
new file mode 100644
index 000000000000..6216a47fc619
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/darwin/source.json
@@ -0,0 +1,5 @@
+{
+  "version": "7.42.3",
+  "url": "https://desktop-release.notion-static.com/Notion-arm64-7.42.3.zip",
+  "hash": "sha512-7UUQq3pMOiTyyiwN0eNIT0L5Yoo+J3DZ1ZMm+IX6vA6n0DtiEYG3iZcQy7lB4PeMghc4VJZdQcrJvX04z61w9Q=="
+}
diff --git a/pkgs/by-name/no/notion-app/darwin/update.mjs b/pkgs/by-name/no/notion-app/darwin/update.mjs
new file mode 100755
index 000000000000..7738901c97a7
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/darwin/update.mjs
@@ -0,0 +1,77 @@
+#!/usr/bin/env nix-shell
+/*
+#!nix-shell -i node --pure --packages cacert nodejs yq-go
+*/
+import * as assert from "node:assert/strict";
+import * as child_process from "node:child_process";
+import * as fsPromises from "node:fs/promises";
+import * as path from "node:path";
+
+const __dirname = import.meta.dirname;
+
+/** @typedef {{
+  version: string;
+  path: `${string}.zip`;
+  sha512: string;
+  releaseDate: string;
+  files: Array<{ url: string; sha512: string; size: number }>;
+}} LiveCheckInfo */
+
+/** @typedef {{
+  version: string;
+  url: string;
+  hash: `sha512-${string}`;
+}} Info */
+
+const BASE_URL = "https://desktop-release.notion-static.com/";
+/**
+ *
+ * @param {"arm64-mac.yml"} liveCheckFile
+ * @returns {Promise<Info>}
+ */
+async function getInfo(liveCheckFile) {
+  const url = /** @type {const} */ (`${BASE_URL}${liveCheckFile}`);
+  const response = await fetch(url);
+  assert.ok(response.ok, `Failed to fetch ${url}`);
+  /** @type {LiveCheckInfo} */
+  const { version, path, sha512 } = JSON.parse(
+    child_process
+      .execSync(`yq eval --output-format=json`, {
+        input: Buffer.from(await response.arrayBuffer()),
+      })
+      .toString()
+  );
+  assert.ok(version, "version is required");
+  assert.ok(path, "path is required");
+  assert.ok(sha512, "sha512 is required");
+  return {
+    version,
+    url: BASE_URL + path,
+    hash: `sha512-${sha512}`,
+  };
+}
+
+async function main() {
+  const filePath = path.join(__dirname, "./source.json");
+  /** @type {Info} */
+  const oldInfo = JSON.parse(
+    await fsPromises.readFile(filePath, { encoding: "utf-8" })
+  );
+  /** @type {Info} */
+  const info = await getInfo("arm64-mac.yml");
+  if (JSON.stringify(oldInfo) === JSON.stringify(info)) {
+    console.log("[update] No updates found");
+    return;
+  }
+  console.log(
+    `[update] Updating Notion ${oldInfo.version} -> ${info.version}`
+  );
+  await fsPromises.writeFile(
+    filePath,
+    JSON.stringify(info, null, 2) + "\n",
+    "utf-8"
+  );
+  console.log("[update] Updating Notion complete");
+}
+
+main();
diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
index 767bda0e3b33..61a5d6a7f557 100644
--- a/pkgs/by-name/no/notion-app/package.nix
+++ b/pkgs/by-name/no/notion-app/package.nix
@@ -1,42 +1 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  unzip,
-}:
-let
-  info = lib.importJSON ./source.json;
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "notion-app";
-  version = info.version;
-
-  src = fetchurl { inherit (info) url hash; };
-
-  sourceRoot = ".";
-  nativeBuildInputs = [ unzip ];
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    mv Notion.app $out/Applications
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update/update.mjs;
-
-  meta = {
-    description = "App to write, plan, collaborate, and get organised";
-    homepage = "https://www.notion.so/";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      xiaoxiangmoe
-      pradyuman
-    ];
-    platforms = [
-      "aarch64-darwin"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
+{ callPackage }: callPackage ./darwin/package.nix { }
diff --git a/pkgs/by-name/no/notion-app/source.json b/pkgs/by-name/no/notion-app/source.json
deleted file mode 100644
index 6216a47fc619..000000000000
--- a/pkgs/by-name/no/notion-app/source.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "7.42.3",
-  "url": "https://desktop-release.notion-static.com/Notion-arm64-7.42.3.zip",
-  "hash": "sha512-7UUQq3pMOiTyyiwN0eNIT0L5Yoo+J3DZ1ZMm+IX6vA6n0DtiEYG3iZcQy7lB4PeMghc4VJZdQcrJvX04z61w9Q=="
-}
diff --git a/pkgs/by-name/no/notion-app/update/jsconfig.json b/pkgs/by-name/no/notion-app/update/jsconfig.json
deleted file mode 100644
index 347a07fb3e23..000000000000
--- a/pkgs/by-name/no/notion-app/update/jsconfig.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "compilerOptions": {
-    "allowJs": true,
-    "checkJs": true,
-    "module": "NodeNext",
-    "noEmit": true,
-    "strict": true
-  }
-}
diff --git a/pkgs/by-name/no/notion-app/update/update.mjs b/pkgs/by-name/no/notion-app/update/update.mjs
deleted file mode 100755
index c6a7e3e4baf9..000000000000
--- a/pkgs/by-name/no/notion-app/update/update.mjs
+++ /dev/null
@@ -1,77 +0,0 @@
-#!/usr/bin/env nix-shell
-/*
-#!nix-shell -i node --pure --packages cacert nodejs yq-go
-*/
-import * as assert from "node:assert/strict";
-import * as child_process from "node:child_process";
-import * as fsPromises from "node:fs/promises";
-import * as path from "node:path";
-
-const __dirname = import.meta.dirname;
-
-/** @typedef {{
-  version: string;
-  path: `${string}.zip`;
-  sha512: string;
-  releaseDate: string;
-  files: Array<{ url: string; sha512: string; size: number }>;
-}} LiveCheckInfo */
-
-/** @typedef {{
-  version: string;
-  url: string;
-  hash: `sha512-${string}`;
-}} Info */
-
-const BASE_URL = "https://desktop-release.notion-static.com/";
-/**
- *
- * @param {"arm64-mac.yml"} liveCheckFile
- * @returns {Promise<Info>}
- */
-async function getInfo(liveCheckFile) {
-  const url = /** @type {const} */ (`${BASE_URL}${liveCheckFile}`);
-  const response = await fetch(url);
-  assert.ok(response.ok, `Failed to fetch ${url}`);
-  /** @type {LiveCheckInfo} */
-  const { version, path, sha512 } = JSON.parse(
-    child_process
-      .execSync(`yq eval --output-format=json`, {
-        input: Buffer.from(await response.arrayBuffer()),
-      })
-      .toString()
-  );
-  assert.ok(version, "version is required");
-  assert.ok(path, "path is required");
-  assert.ok(sha512, "sha512 is required");
-  return {
-    version,
-    url: BASE_URL + path,
-    hash: `sha512-${sha512}`,
-  };
-}
-
-async function main() {
-  const filePath = path.join(__dirname, "../source.json");
-  /** @type {Info} */
-  const oldInfo = JSON.parse(
-    await fsPromises.readFile(filePath, { encoding: "utf-8" })
-  );
-  /** @type {Info} */
-  const info = await getInfo("arm64-mac.yml");
-  if (JSON.stringify(oldInfo) === JSON.stringify(info)) {
-    console.log("[update] No updates found");
-    return;
-  }
-  console.log(
-    `[update] Updating Notion ${oldInfo.version} -> ${info.version}`
-  );
-  await fsPromises.writeFile(
-    filePath,
-    JSON.stringify(info, null, 2) + "\n",
-    "utf-8"
-  );
-  console.log("[update] Updating Notion complete");
-}
-
-main();
