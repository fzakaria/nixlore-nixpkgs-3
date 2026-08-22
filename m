From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] bun: pass llvmPackages_23 to tests and simplify update.mts
Date: Sat, 22 Aug 2026 12:53:55 +0000
Message-ID: <555390.patch.0fd1288ed881@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/0fd1288ed8814a4bbc3b21f3bc14917de1cb4add
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125355.svwkqB15668z5-LDcwEGB3k5e2ur5Uvpu7Kb8DhNgmI@z>

Assisted-by: Antigravity CLI (Gemini 4 Neon)
---
 pkgs/by-name/bu/bun-unwrapped/package.nix |   8 +-
 pkgs/by-name/bu/bun-unwrapped/update.mts  | 448 +++++++++++++---------
 pkgs/by-name/bu/bun-unwrapped/webkit.nix  |   6 +-
 3 files changed, 275 insertions(+), 187 deletions(-)

diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index f0b4ac87ebc3..a3ac423f70d3 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -157,7 +157,7 @@ let
     meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 
-  # Keep these directories in sync with NODE_MODULE_DIRS in update.py and
+  # Keep these directories in sync with nodeModulesDirs in update.mts and
   # emitPackageInstall() calls in upstream codegen.ts.
   nodeModules = buildPackages.stdenvNoCC.mkDerivation {
     pname = "bun-node-modules";
@@ -406,12 +406,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   # macOS libicucore lacks _ubrk_clone. Use Nix ICU until Bun stops needing it.
   postFixup = lib.optionalString isDarwin ''
-    '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' "$out/bin/bun" \
+    '${lib.getExe' buildPackages.cctools "${buildPackages.cctools.targetPrefix}install_name_tool"}' "$out/bin/bun" \
       -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
-    '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed "$out/bin/bun"
+    '${lib.getExe buildPackages.rcodesign}' sign --code-signature-flags linker-signed "$out/bin/bun"
   '';
 
   doInstallCheck = buildPlatform.canExecute hostPlatform;
+  # wasm-streaming.test.ts starts a local Bun.serve() server in installCheckPhase.
   __darwinAllowLocalNetworking = true;
   installCheckPhase = ''
     runHook preInstallCheck
@@ -464,6 +465,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests = lib.optionalAttrs (!isCross) (
       callPackages ./tests.nix {
         bun-unwrapped = finalAttrs.finalPackage;
+        llvmPackages = llvmPackages_23;
         inherit bootstrap rustcWithLibSrc cargo;
       }
     );
diff --git a/pkgs/by-name/bu/bun-unwrapped/update.mts b/pkgs/by-name/bu/bun-unwrapped/update.mts
index 5c6f00261104..e25ddfc285ba 100755
--- a/pkgs/by-name/bu/bun-unwrapped/update.mts
+++ b/pkgs/by-name/bu/bun-unwrapped/update.mts
@@ -2,25 +2,24 @@
 /*
 #!nix-shell -i node -p cacert coreutils git nix nix-prefetch-git nodejs
 */
-import { execFileSync, spawnSync } from "node:child_process";
+import { execFile, execFileSync, spawnSync } from "node:child_process";
 import {
-  chmodSync,
   mkdirSync,
   mkdtempSync,
   readdirSync,
   readFileSync,
-  renameSync,
   rmSync,
-  statSync,
   writeFileSync,
 } from "node:fs";
 import { tmpdir } from "node:os";
 import { join, resolve } from "node:path";
 import process from "node:process";
-import { parseArgs } from "node:util";
+import { parseArgs, promisify } from "node:util";
+
+const execFileAsync = promisify(execFile);
 
 const packageDir = import.meta.dirname;
-const root = resolve(packageDir, "../../../..");
+const nixpkgsRoot = resolve(packageDir, "../../../..");
 const sourcesFile = join(packageDir, "sources.json");
 const bunRepo = "https://github.com/oven-sh/bun";
 const fakeHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
@@ -39,6 +38,7 @@ const nodeModulesTargets = {
   "aarch64-linux": ["linux", "arm64"],
   "x86_64-linux": ["linux", "x64"],
 } as const;
+
 // Mirrors package.nix and upstream's emitPackageInstall() calls.
 const nodeModulesDirs = [
   ".",
@@ -74,55 +74,86 @@ interface Sources {
   webkit: WebKitPin;
 }
 
-function output(
+interface RunOptions {
+  cwd?: string;
+  env?: NodeJS.ProcessEnv;
+}
+
+function run(
   command: string,
   args: string[],
-  cwd = root,
-  env = process.env,
+  options: RunOptions = {},
 ): string {
   return execFileSync(command, args, {
-    cwd,
-    env,
+    cwd: options.cwd ?? nixpkgsRoot,
+    env: options.env ?? process.env,
     encoding: "utf8",
     stdio: ["ignore", "pipe", "inherit"],
     maxBuffer: 16 * 1024 * 1024,
   }).trim();
 }
 
-function nixString(value: string): string {
-  return JSON.stringify(value).replaceAll("${", "\\${");
-}
-
 function capture(pattern: RegExp, text: string, source: string): string {
   const value = pattern.exec(text)?.[1];
-  if (value === undefined)
+  if (value === undefined) {
     throw new Error(`Cannot parse ${source}: ${pattern}`);
+  }
   return value;
 }
 
-function isRecord(value: unknown): value is Record<string, unknown> {
-  return typeof value === "object" && value !== null && !Array.isArray(value);
-}
-
-function prefetch(
+async function prefetch(
   url: string,
   unpack = false,
-): { hash: string; storePath: string } {
-  const args = ["store", "prefetch-file", "--json"];
+): Promise<{ hash: string; storePath: string }> {
+  const args = [
+    "--extra-experimental-features",
+    "nix-command",
+    "store",
+    "prefetch-file",
+    "--json",
+  ];
   if (unpack) args.push("--unpack");
-  const result: unknown = JSON.parse(output("nix", [...args, url]));
-  if (
-    !isRecord(result) ||
-    typeof result.hash !== "string" ||
-    typeof result.storePath !== "string"
-  ) {
+  const { stdout } = await execFileAsync("nix", [...args, url], {
+    cwd: nixpkgsRoot,
+    encoding: "utf8",
+    maxBuffer: 16 * 1024 * 1024,
+  });
+  const result = JSON.parse(stdout.trim()) as Record<string, unknown>;
+  if (typeof result.hash !== "string" || typeof result.storePath !== "string") {
     throw new Error(`Invalid prefetch result for ${url}`);
   }
   return { hash: result.hash, storePath: result.storePath };
 }
 
-function stableReleases(): Map<string, string> {
-  const tags = output("git", [
+async function mapConcurrent<T, R>(
+  items: readonly T[],
+  limit: number,
+  fn: (item: T) => Promise<R>,
+): Promise<R[]> {
+  const results: R[] = [];
+  let next = 0;
+
+  async function worker(): Promise<void> {
+    while (next < items.length) {
+      const index = next++;
+      const item = items[index];
+      if (item !== undefined) {
+        results[index] = await fn(item);
+      }
+    }
+  }
+
+  const count = Math.min(limit, items.length);
+  await Promise.all(Array.from({ length: count }, worker));
+  return results;
+}
+
+function bootstrapUrl(version: string, name: string): string {
+  return `${bunRepo}/releases/download/bun-v${version}/${name}.zip`;
+}
+
+function fetchStableReleases(): Map<string, string> {
+  const tags = run("git", [
     "ls-remote",
     "--tags",
     "--refs",
@@ -148,8 +179,9 @@ function resolveConstant(
     const literal: unknown = JSON.parse(value);
     if (typeof literal === "string") return literal;
   }
-  if (!/^\w+$/.test(value))
+  if (!/^\w+$/.test(value)) {
     throw new Error(`Invalid constant in ${source}: ${value}`);
+  }
   return capture(
     new RegExp(`\\bconst\\s+${value}(?:\\s*:[^=]+)?\\s*=\\s*"([^"]+)"`),
     text,
@@ -157,18 +189,47 @@ function resolveConstant(
   );
 }
 
-function sourceArchives(source: string): Archive[] {
-  const dir = join(source, "scripts/build/deps");
+function readNodejsHeadersArchive(source: string): Archive {
+  const headersFile = join(source, "scripts/build/deps/nodejs-headers.ts");
+  const text = readFileSync(headersFile, "utf8");
+  const versionExpr = capture(
+    /export const NODEJS_VERSION = ([^;]+);/,
+    text,
+    headersFile,
+  ).trim();
+
+  let nodeVersion: string;
+  if (versionExpr === "pins.nodejs.version") {
+    const ciPins = join(source, "scripts/build/ci-images/spec.ts");
+    nodeVersion = capture(
+      /nodejs:\s*\{\s*version:\s*"([^"]+)"/,
+      readFileSync(ciPins, "utf8"),
+      ciPins,
+    );
+  } else {
+    nodeVersion = resolveConstant(text, versionExpr, headersFile);
+  }
+
+  return {
+    name: "nodejs-headers",
+    url: `https://nodejs.org/dist/v${nodeVersion}/node-v${nodeVersion}-headers.tar.gz`,
+  };
+}
+
+function readSourceArchives(source: string): Archive[] {
+  const depsDir = join(source, "scripts/build/deps");
   const archives = new Map<string, Archive>();
-  for (const file of readdirSync(dir)) {
+
+  for (const file of readdirSync(depsDir)) {
     if (!file.endsWith(".ts")) continue;
-    const path = join(dir, file);
+    const path = join(depsDir, file);
     const text = readFileSync(path, "utf8");
     if (
       !text.includes('kind: "github-archive"') ||
       /enabled:\s*cfg\s*=>\s*cfg\.windows\b/.test(text)
-    )
+    ) {
       continue;
+    }
 
     const symbol = capture(/export const (\w+): Dependency/, text, path);
     const name = capture(/name:\s*"([^"]+)"/, text, path);
@@ -184,58 +245,39 @@ function sourceArchives(source: string): Archive[] {
     });
   }
 
-  const index = join(dir, "index.ts");
-  const deps = capture(
+  const indexFile = join(depsDir, "index.ts");
+  const allDepsBlock = capture(
     /export const allDeps:[^=]+?=\s*\[(.*?)\];/s,
-    readFileSync(index, "utf8"),
-    index,
+    readFileSync(indexFile, "utf8"),
+    indexFile,
   );
+
   const downloads: Archive[] = [];
-  for (const [, symbol] of deps
+  for (const [, symbol] of allDepsBlock
     .replace(/\/\/[^\n]*/g, "")
     .matchAll(/^\s*(\w+)\s*,/gm)) {
-    const archive = symbol && archives.get(symbol);
+    const archive = symbol ? archives.get(symbol) : undefined;
     if (archive) downloads.push(archive);
   }
-
-  const headers = join(dir, "nodejs-headers.ts");
-  const text = readFileSync(headers, "utf8");
-  const nodeVersionExpr = capture(
-    /export const NODEJS_VERSION = ([^;]+);/,
-    text,
-    headers,
-  ).trim();
-  const ciPins = join(source, "scripts/build/ci-images/spec.ts");
-  const nodeVersion =
-    nodeVersionExpr === "pins.nodejs.version"
-      ? capture(
-          /nodejs:\s*\{\s*version:\s*"([^"]+)"/,
-          readFileSync(ciPins, "utf8"),
-          ciPins,
-        )
-      : resolveConstant(text, nodeVersionExpr, headers);
-  downloads.push({
-    name: "nodejs-headers",
-    url: `https://nodejs.org/dist/v${nodeVersion}/node-v${nodeVersion}-headers.tar.gz`,
-  });
+  downloads.push(readNodejsHeadersArchive(source));
   return downloads;
 }
 
-function pinWebKit(
+function updateWebKitPin(
   source: string,
   current: WebKitPin,
   force: boolean,
 ): WebKitPin {
-  const path = join(source, "scripts/build/deps/webkit.ts");
+  const webkitFile = join(source, "scripts/build/deps/webkit.ts");
   const rev = capture(
     /export const WEBKIT_VERSION = "([^"]+)";/,
-    readFileSync(path, "utf8"),
-    path,
+    readFileSync(webkitFile, "utf8"),
+    webkitFile,
   );
   if (rev === current.rev && current.version && !force) return current;
 
-  const result: unknown = JSON.parse(
-    output("nix-prefetch-git", [
+  const result = JSON.parse(
+    run("nix-prefetch-git", [
       "--quiet",
       "--url",
       "https://github.com/oven-sh/WebKit.git",
@@ -246,18 +288,14 @@ function pinWebKit(
       "--sparse-checkout",
       current.sparseCheckout.join("\n"),
     ]),
-  );
-  if (!isRecord(result) || typeof result.date !== "string") {
-    throw new Error("nix-prefetch-git returned no WebKit commit date");
-  }
+  ) as Record<string, unknown>;
+
   const hash = result.hash ?? result.sha256;
-  if (typeof hash !== "string")
-    throw new Error("nix-prefetch-git returned no WebKit hash");
-  const day = capture(
-    /^(\d{4}-\d{2}-\d{2})T/,
-    result.date,
-    "WebKit commit date",
-  );
+  if (typeof result.date !== "string" || typeof hash !== "string") {
+    throw new Error("nix-prefetch-git returned incomplete WebKit metadata");
+  }
+
+  const day = capture(/^(\d{4}-\d{2}-\d{2})T/, result.date, "WebKit date");
   return {
     rev,
     version: `0-unstable-${day}`,
@@ -266,103 +304,156 @@ function pinWebKit(
   };
 }
 
-function cargoHash(version: string, source: string): string {
-  const expression = `
-let pkgs = import ./. {}; in
+function computeCargoHash(version: string, source: string): string {
+  const expr = `{ version, source, fakeHash }:
+let
+  pkgs = import ./. { };
+in
 pkgs.rustPlatform.fetchCargoVendor {
   pname = "bun-cargo-deps";
-  version = ${nixString(version)};
-  src = builtins.storePath ${nixString(source)};
-  hash = ${nixString(fakeHash)};
+  inherit version;
+  src = builtins.storePath source;
+  hash = fakeHash;
 }`;
+
   const result = spawnSync(
-    "nix",
-    ["build", "--impure", "--no-link", "--expr", expression],
+    "nix-build",
+    [
+      "--no-out-link",
+      "--argstr",
+      "version",
+      version,
+      "--argstr",
+      "source",
+      source,
+      "--argstr",
+      "fakeHash",
+      fakeHash,
+      "-E",
+      expr,
+    ],
     {
-      cwd: root,
+      cwd: nixpkgsRoot,
       encoding: "utf8",
       maxBuffer: 16 * 1024 * 1024,
     },
   );
   if (result.error) throw result.error;
+
   const hash = /got:\s+(sha256-[A-Za-z0-9+/=]+)/.exec(result.stderr)?.[1];
-  if (!hash)
+  if (!hash) {
     throw new Error(
       `Cannot determine Cargo vendor hash:\n${result.stdout}${result.stderr}`,
     );
+  }
   return hash;
 }
 
-function bootstrapUrl(version: string, name: string): string {
-  return `${bunRepo}/releases/download/bun-v${version}/${name}.zip`;
-}
-
-function bootstrapPath(version: string, asset: BootstrapPin): string {
-  const expression = `
-let pkgs = import ./. {}; in
+function buildBootstrap(
+  version: string,
+  assets: Record<string, BootstrapPin>,
+): string {
+  const expr = `{ version, bunRepo, assetsJson }:
+let
+  pkgs = import ./. { };
+  inherit (pkgs.stdenv) buildPlatform;
+  platformKey =
+    buildPlatform.system
+    + pkgs.lib.optionalString buildPlatform.isMusl "-musl";
+  assets = builtins.fromJSON assetsJson;
+  asset =
+    assets.\${platformKey}
+      or (throw "Unsupported Bun bootstrap platform: \${platformKey}");
+in
 pkgs.stdenvNoCC.mkDerivation {
   pname = "bun-update-bootstrap";
-  version = ${nixString(version)};
+  inherit version;
   src = pkgs.fetchurl {
-    url = ${nixString(bootstrapUrl(version, asset.name))};
-    hash = ${nixString(asset.hash)};
+    url = "\${bunRepo}/releases/download/bun-v\${version}/\${asset.name}.zip";
+    inherit (asset) hash;
   };
-  sourceRoot = ${nixString(asset.name)};
-  nativeBuildInputs = [ pkgs.unzip ]
-    ++ pkgs.lib.optionals pkgs.stdenv.buildPlatform.isLinux [ pkgs.autoPatchelfHook ];
-  buildInputs = pkgs.lib.optionals pkgs.stdenv.buildPlatform.isLinux [
-    pkgs.openssl pkgs.stdenv.cc.cc.lib
-  ];
-  postFixup = pkgs.lib.optionalString pkgs.stdenv.buildPlatform.isDarwin ''
-    \${pkgs.lib.getExe' pkgs.cctools "install_name_tool"} "$out/bin/bun" \\
-      -change /usr/lib/libicucore.A.dylib '\${pkgs.lib.getLib pkgs.darwin.ICU}/lib/libicucore.A.dylib'
-    \${pkgs.lib.getExe pkgs.rcodesign} sign --code-signature-flags linker-signed "$out/bin/bun"
-  '';
+  sourceRoot = asset.name;
+  nativeBuildInputs =
+    [ pkgs.unzip ]
+    ++ pkgs.lib.optional buildPlatform.isLinux pkgs.patchelf
+    ++ pkgs.lib.optionals buildPlatform.isDarwin [
+      pkgs.cctools
+      pkgs.rcodesign
+    ];
+  buildInputs = pkgs.lib.optional buildPlatform.isDarwin pkgs.darwin.ICU;
+  dontConfigure = true;
+  dontBuild = true;
   installPhase = ''
     runHook preInstall
     install -Dm755 bun "$out/bin/bun"
     runHook postInstall
   '';
+  postFixup =
+    pkgs.lib.optionalString buildPlatform.isLinux ''
+      if patchelf --print-interpreter "$out/bin/bun" >/dev/null 2>&1; then
+        patchelf --set-interpreter '\${pkgs.stdenv.cc.bintools.dynamicLinker}' "$out/bin/bun"
+      fi
+    ''
+    + pkgs.lib.optionalString buildPlatform.isDarwin ''
+      '\${pkgs.lib.getExe' pkgs.cctools "\${pkgs.cctools.targetPrefix}install_name_tool"}' \\
+        "$out/bin/bun" \\
+        -change /usr/lib/libicucore.A.dylib \\
+        '\${pkgs.lib.getLib pkgs.darwin.ICU}/lib/libicucore.A.dylib'
+      '\${pkgs.lib.getExe pkgs.rcodesign}' sign \\
+        --code-signature-flags linker-signed \\
+        "$out/bin/bun"
+    '';
   meta.sourceProvenance = [ pkgs.lib.sourceTypes.binaryNativeCode ];
 }`;
-  return output("nix", [
-    "build",
-    "--impure",
-    "--no-link",
-    "--print-out-paths",
-    "--expr",
-    expression,
+
+  return run("nix-build", [
+    "--no-out-link",
+    "--argstr",
+    "version",
+    version,
+    "--argstr",
+    "bunRepo",
+    bunRepo,
+    "--argstr",
+    "assetsJson",
+    JSON.stringify(assets),
+    "-E",
+    expr,
   ]);
 }
 
-function nodeModulesHashes(
+function computeNodeModulesHashes(
   source: string,
-  bootstrap: string,
+  bootstrapDir: string,
 ): Record<string, string> {
   const tmp = mkdtempSync(join(tmpdir(), "bun-update-"));
   const hashes: Record<string, string> = {};
+
   try {
+    const bunBin = join(bootstrapDir, "bin/bun");
     for (const [platform, [os, cpu]] of Object.entries(nodeModulesTargets)) {
       const checkout = join(tmp, platform);
-      output("cp", ["-R", "--reflink=auto", source, checkout]);
-      output("chmod", ["-R", "u+w", checkout]);
       const home = join(tmp, `home-${platform}`);
       const cache = join(tmp, `cache-${platform}`);
+      const result = join(tmp, `node-modules-${platform}`);
+
+      run("cp", ["-R", "--reflink=auto", source, checkout]);
+      run("chmod", ["-R", "u+w", checkout]);
       mkdirSync(home);
       mkdirSync(cache);
+      mkdirSync(result);
+
       const env = { ...process.env, HOME: home, BUN_INSTALL_CACHE_DIR: cache };
       console.log(`Installing Node modules for ${platform}`);
       for (const dir of nodeModulesDirs) {
-        output(
-          join(bootstrap, "bin/bun"),
+        run(
+          bunBin,
           ["install", "--frozen-lockfile", `--os=${os}`, `--cpu=${cpu}`],
-          join(checkout, dir),
-          env,
+          { cwd: join(checkout, dir), env },
         );
       }
-      const result = join(tmp, `node-modules-${platform}`);
-      mkdirSync(result);
-      output(
+
+      run(
         "cp",
         [
           "-R",
@@ -370,9 +461,15 @@ function nodeModulesHashes(
           ...nodeModulesDirs.map((dir) => join(dir, "node_modules")),
           result,
         ],
-        checkout,
+        { cwd: checkout },
       );
-      hashes[platform] = output("nix", ["hash", "path", result]);
+      hashes[platform] = run("nix", [
+        "--extra-experimental-features",
+        "nix-command",
+        "hash",
+        "path",
+        result,
+      ]);
     }
     return hashes;
   } finally {
@@ -380,20 +477,7 @@ function nodeModulesHashes(
   }
 }
 
-function saveSources(sources: Sources): void {
-  const mode = statSync(sourcesFile).mode & 0o777;
-  const tmp = mkdtempSync(join(packageDir, ".sources-"));
-  try {
-    const file = join(tmp, "sources.json");
-    writeFileSync(file, `${JSON.stringify(sources, null, 2)}\n`);
-    chmodSync(file, mode);
-    renameSync(file, sourcesFile);
-  } finally {
-    rmSync(tmp, { recursive: true, force: true });
-  }
-}
-
-function main(): void {
+async function main(): Promise<void> {
   const { values } = parseArgs({
     options: {
       version: { type: "string" },
@@ -407,64 +491,70 @@ function main(): void {
     );
     return;
   }
-  const current: Sources = JSON.parse(readFileSync(sourcesFile, "utf8"));
-  const releases = stableReleases();
+
+  const current = JSON.parse(readFileSync(sourcesFile, "utf8")) as Sources;
+  const releases = fetchStableReleases();
   const version =
     values.version ??
     [...releases.keys()]
       .sort((a, b) => a.localeCompare(b, "en", { numeric: true }))
       .at(-1);
   if (!version) throw new Error("No stable Bun releases found");
+
   const revision = releases.get(version);
   if (!revision) throw new Error(`Bun release bun-v${version} does not exist`);
+
   if (version === current.version && !values.force) {
     console.log(`Bun ${version} is already up to date`);
     return;
   }
 
   console.log(`Updating Bun ${current.version} -> ${version}`);
-  const { hash: sourceHash, storePath: source } = prefetch(
+  const { hash: sourceHash, storePath: source } = await prefetch(
     `${bunRepo}/archive/${revision}.tar.gz`,
     true,
   );
-  const downloads = sourceArchives(source).map((archive) => ({
-    ...archive,
-    hash: prefetch(archive.url).hash,
-  }));
+  const cachedDownloads = new Map(
+    current.downloads.map((item) => [item.url, item.hash]),
+  );
+  const downloads = await mapConcurrent(
+    readSourceArchives(source),
+    4,
+    async (archive) => {
+      const cachedHash = values.force
+        ? undefined
+        : cachedDownloads.get(archive.url);
+      const hash = cachedHash ?? (await prefetch(archive.url)).hash;
+      return { ...archive, hash };
+    },
+  );
   const bootstrapAssets: Record<string, BootstrapPin> = Object.fromEntries(
-    Object.entries(bootstrapNames).map(([platform, name]) => [
-      platform,
-      { name, hash: prefetch(bootstrapUrl(version, name)).hash },
-    ]),
+    await mapConcurrent(
+      Object.entries(bootstrapNames),
+      4,
+      async ([platform, name]) => {
+        const { hash } = await prefetch(bootstrapUrl(version, name));
+        return [platform, { name, hash }] as const;
+      },
+    ),
   );
-  const webkit = pinWebKit(source, current.webkit, values.force);
-  const vendorHash = cargoHash(version, source);
-  const platform = output("nix", [
-    "eval",
-    "--impure",
-    "--raw",
-    "--expr",
-    `
-let pkgs = import ./. {}; in
-pkgs.stdenv.buildPlatform.system
-+ pkgs.lib.optionalString pkgs.stdenv.buildPlatform.isMusl "-musl"
-`,
-  ]);
-  const asset = bootstrapAssets[platform];
-  if (!asset)
-    throw new Error(`Unsupported Bun bootstrap platform: ${platform}`);
-  const bootstrap = bootstrapPath(version, asset);
-  saveSources({
+  const webkit = updateWebKitPin(source, current.webkit, values.force);
+  const cargoHash = computeCargoHash(version, source);
+  const bootstrapDir = buildBootstrap(version, bootstrapAssets);
+  const nodeModulesHashes = computeNodeModulesHashes(source, bootstrapDir);
+
+  const updated: Sources = {
     version,
     revision,
     sourceHash,
-    cargoHash: vendorHash,
+    cargoHash,
     bootstrapAssets,
-    nodeModulesHashes: nodeModulesHashes(source, bootstrap),
+    nodeModulesHashes,
     downloads,
     webkit,
-  });
+  };
+  writeFileSync(sourcesFile, `${JSON.stringify(updated, null, 2)}\n`);
   console.log(`Updated ${sourcesFile}`);
 }
 
-main();
+await main();
diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit.nix b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
index 3136adb32bbb..f88e14294b8d 100644
--- a/pkgs/by-name/bu/bun-unwrapped/webkit.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
@@ -35,7 +35,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "bun-webkit";
   inherit (sources.webkit) version;
 
-  # update.py updates the revision and hash, not sparseCheckout. Add paths when
+  # update.mts updates the revision and hash, not sparseCheckout. Add paths when
   # a new WebKit revision needs them.
   src = fetchgit {
     name = "bun-webkit-source";
@@ -102,10 +102,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_WEB_RTC" false)
     (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" false)
   ]
-  # Clang 21 omits BuiltinsSourceProvider's vtable when consuming WebKit's PCH.
-  ++ lib.optionals (isDarwin && lib.versions.major llvmPackages.clang.version == "21") [
-    (lib.cmakeBool "CMAKE_DISABLE_PRECOMPILE_HEADERS" true)
-  ]
   ++ lib.optionals isDarwin [
     (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" llvmPackages.stdenv.hostPlatform.darwinMinVersion)
     (lib.cmakeFeature "CMAKE_OSX_SYSROOT" "")
