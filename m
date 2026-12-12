From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rea: 7.1.0 -> 7.2.0
Date: Sat, 12 Dec 2026 20:05:20 +0000
Message-ID: <601512.patch.12d5e1e7697c@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/12d5e1e7697cbe6e43026e2526a96667602999bb
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0

Assisted-by: Codex (gpt-6.2-sol)
---
 doc/release-notes/rl-2705.section.md   |   2 +
 pkgs/by-name/re/rea/darwin-helpers.nix |  41 +++++++
 pkgs/by-name/re/rea/node-pty.nix       |  71 ++++++++++++
 pkgs/by-name/re/rea/package.nix        | 144 +++++++++++++++++++++---
 pkgs/by-name/re/rea/smoke-test.mjs     | 146 +++++++++++++++++++++++++
 pkgs/by-name/re/rea/smoke-test.nix     |  13 +++
 6 files changed, 399 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/re/rea/darwin-helpers.nix
 create mode 100644 pkgs/by-name/re/rea/node-pty.nix
 create mode 100644 pkgs/by-name/re/rea/smoke-test.mjs
 create mode 100644 pkgs/by-name/re/rea/smoke-test.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..3d42d9b9c503 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -30,6 +30,8 @@
 
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
+- `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
+
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
diff --git a/pkgs/by-name/re/rea/darwin-helpers.nix b/pkgs/by-name/re/rea/darwin-helpers.nix
new file mode 100644
index 000000000000..e784c5ffaf2c
--- /dev/null
+++ b/pkgs/by-name/re/rea/darwin-helpers.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  swift,
+  src,
+  version,
+}:
+
+stdenv.mkDerivation {
+  pname = "rea-darwin-helpers";
+  inherit src version;
+
+  strictDeps = true;
+  nativeBuildInputs = [ swift ];
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    swiftc -O -parse-as-library -target ${stdenv.hostPlatform.swift.triple} \
+      bridge/process/ProcessRunTokenReader.swift \
+      bridge/process/ProcessRunTokenReaderMain.swift \
+      -o rea-process-token-reader
+
+    ln -s "$PWD/bridge/native/ReaNativeUI.swift" main.swift
+    swiftc -O -target ${stdenv.hostPlatform.swift.triple} bridge/native/NativeUIChildren.swift \
+      bridge/native/NativeUIValues.swift main.swift -o rea-native-ui
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 rea-process-token-reader "$out/bin/rea-process-token-reader"
+    install -Dm755 rea-native-ui "$out/bin/rea-native-ui"
+    runHook postInstall
+  '';
+
+  meta = {
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/re/rea/node-pty.nix b/pkgs/by-name/re/rea/node-pty.nix
new file mode 100644
index 000000000000..35d95aff7f68
--- /dev/null
+++ b/pkgs/by-name/re/rea/node-pty.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  nodejs,
+  python3,
+}:
+
+let
+  buildNodejs = nodejs.__spliced.buildHost or nodejs;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rea-node-pty";
+  version = "1.1.0";
+
+  # The npm loader uses Lydell's fork version, which differs from
+  # the version of the Microsoft release with the same number.
+  src = fetchFromGitHub {
+    owner = "lydell";
+    repo = "node-pty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X4pPLcLm15Bb7ooYTGmhme/x0JWjAcEwy9YdFJkaRcg=";
+  };
+
+  # Use the headers from the fork's yarn.lock.
+  nodeAddonApi = fetchurl {
+    url = "https://registry.npmjs.org/node-addon-api/-/node-addon-api-7.1.0.tgz";
+    hash = "sha256-jmIfFQZ4sYMiXDlMD6ynM4OW60+mILRHuImV+JkK9SI=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    nodejs
+    python3
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+    node -e '
+      if (require("./package.json").forkVersion !== process.argv[1])
+        throw new Error("Unexpected PTY fork version");
+    ' "${finalAttrs.version}"
+    mkdir -p node_modules/node-addon-api
+    tar -xf "$nodeAddonApi" -C node_modules/node-addon-api --strip-components=1
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    # Use the npm-bundled node-gyp with Nixpkgs' Darwin sandbox fallback.
+    node "${buildNodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" \
+      rebuild --nodedir="${nodejs}" --arch="${stdenv.hostPlatform.node.arch}"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 build/Release/pty.node "$out/pty.node"
+    install -Dm644 LICENSE "$out/share/licenses/node-pty/LICENSE"
+    install -Dm644 node_modules/node-addon-api/LICENSE.md "$out/share/licenses/node-addon-api/LICENSE.md"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install -m755 build/Release/spawn-helper "$out/spawn-helper"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  meta.license = lib.licenses.mit;
+})
diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index e960ce2c01b0..3ba41dcf4964 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -1,14 +1,33 @@
 {
   lib,
+  stdenv,
   buildNpmPackage,
+  callPackage,
   fetchFromGitHub,
+  nix-update-script,
   nodejs,
+  procps,
   versionCheckHook,
 }:
 
+let
+  inherit (stdenv) buildPlatform hostPlatform;
+
+  # REA's Linux PTY capture requires a glibc-linked Node runtime.
+  withNativePty =
+    hostPlatform.system == "aarch64-darwin"
+    || (
+      hostPlatform.libc == "glibc"
+      && builtins.elem hostPlatform.system [
+        "aarch64-linux"
+        "x86_64-linux"
+      ]
+    );
+  canExecute = buildPlatform.canExecute hostPlatform;
+in
 buildNpmPackage (finalAttrs: {
   pname = "rea";
-  version = "7.1.0";
+  version = "7.2.0";
 
   __structuredAttrs = true;
 
@@ -16,45 +35,134 @@ buildNpmPackage (finalAttrs: {
     owner = "morluto";
     repo = "rea";
     tag = "rea-agents-${finalAttrs.version}";
-    hash = "sha256-z2vRwBQ5mYwGiCGNWqPXWOKd2KtoQuRBqfk5CVEopaU=";
+    hash = "sha256-nwvTyF9j/Hpo4H+F8xwiWxJoEsqwXTzWeMs17fr4VmU=";
   };
 
-  npmDepsHash = "sha256-j/9FPLiyrpq2ztrVIsyx3rjGds2c/hygSYfLvmSiyoY=";
+  inherit nodejs;
+  npmDepsHash = "sha256-XxeR0aO5B4ADtqOnBKIIGjxDKYliR6fbGDpkKAUGqTs=";
 
+  # Frida's install script downloads a native binding. Preserve the locked
+  # platform dependencies used by PTY capture and XZ decoding.
   npmFlags = [ "--ignore-scripts" ];
 
-  postPatch = ''
-    substituteInPlace package.json \
-      --replace-fail '"node": "^22.23.4 || ^24.22.1 || >=26.12.1"' '"node": "^22.23.4 || ^24.21.0 || >=26.12.1"' \
-      --replace-fail '"prepack": "node scripts/prepack.mjs"' '"prepack": "true"' \
-      --replace-fail '"prepare": "node scripts/prepare.mjs"' '"prepare": "true"'
-
-    substituteInPlace src/domain/runtimeVersion.ts \
-      --replace-fail '"^22.23.4 || ^24.22.1 || >=26.12.1"' '"^22.23.4 || ^24.21.0 || >=26.12.1"'
+  # Rolldown runs on the build platform. Select host binaries when pruning
+  # the production dependencies after compilation.
+  npmPruneFlags = lib.optionals (buildPlatform != hostPlatform) (
+    [
+      "--cpu=${hostPlatform.node.arch}"
+      "--os=${hostPlatform.node.platform}"
+    ]
+    ++ lib.optional hostPlatform.isLinux "--libc=${hostPlatform.libc}"
+  );
 
-    substituteInPlace scripts/run-typescript.mjs \
-      --replace-fail '? "tsrs"' '? "typescript"'
+  preBuild = lib.optionalString hostPlatform.isLinux ''
+    # Setup registers Node and the REA script directly. Resolve ps for both entry points.
+    substituteInPlace src/process/systemPs.ts \
+      --replace-fail '  "/run/current-system/sw/bin/ps",' \
+      '  "/run/current-system/sw/bin/ps",
+        "${lib.getExe' procps "ps"}",'
   '';
 
   npmBuildScript = "compile";
 
   postBuild = ''
     npm run artifacts:skills
+    node scripts/generate-skill-metadata.mjs --check
   '';
 
-  npmPackFlags = [ "--ignore-scripts" ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
+  outputs = [
+    "out"
+    "skills"
   ];
+
+  # A skills-only install is documentation and has no runtime closure.
+  outputChecks.skills.allowedReferences = [ ];
+
+  postInstall = ''
+    packageRoot="$out/lib/node_modules/rea-agents"
+
+    rm -rf "$packageRoot/node_modules/frida"
+
+    mkdir -p "$skills/share/skills/rea"
+    mv "$packageRoot/skills/reverse-engineer-anything" "$skills/share/skills/rea/"
+    rmdir "$packageRoot/skills"
+    ln -s "$skills/share/skills/rea" "$packageRoot/skills"
+    install -Dm644 LICENSE "$skills/share/licenses/rea/LICENSE"
+  ''
+  + lib.optionalString (buildPlatform != hostPlatform) ''
+    # The npm setup hook patches dependency scripts to use the build-time Node.
+    patchShebangs --host --update "$packageRoot/node_modules"
+  ''
+  + lib.optionalString (hostPlatform.isLinux && hostPlatform.libc != "glibc") ''
+    # npm's Linux PTY optional dependencies match CPU and OS regardless of libc.
+    rm -rf "$packageRoot"/node_modules/@lydell/node-pty-linux-*
+  ''
+  + lib.optionalString withNativePty (
+    let
+      platformPty = "@lydell/node-pty-${hostPlatform.node.platform}-${hostPlatform.node.arch}";
+      nodePty = callPackage ./node-pty.nix { inherit (finalAttrs) nodejs; };
+    in
+    ''
+      ptyRoot="$packageRoot/node_modules/${platformPty}"
+      node -e '
+        const [modules, platform, version] = process.argv.slice(1);
+        for (const name of ["@lydell/node-pty", platform]) {
+          const manifest = require(modules + "/" + name + "/package.json");
+          if (manifest.version !== version)
+            throw new Error(name + " version differs from the source-built PTY");
+        }
+      ' "$packageRoot/node_modules" "${platformPty}" "${nodePty.version}"
+
+      install -m755 ${nodePty}/pty.node "$ptyRoot/pty.node"
+      install -Dm644 ${nodePty}/share/licenses/node-pty/LICENSE \
+        "$out/share/licenses/node-pty/LICENSE"
+      install -Dm644 ${nodePty}/share/licenses/node-addon-api/LICENSE.md \
+        "$out/share/licenses/node-addon-api/LICENSE.md"
+    ''
+    + lib.optionalString hostPlatform.isDarwin ''
+      install -m755 ${nodePty}/spawn-helper "$ptyRoot/spawn-helper"
+    ''
+  )
+  + lib.optionalString hostPlatform.isDarwin (
+    let
+      helpers = callPackage ./darwin-helpers.nix { inherit (finalAttrs) src version; };
+    in
+    ''
+      install -m755 ${helpers}/bin/rea-process-token-reader "$packageRoot/bridge/process/"
+      install -m755 ${helpers}/bin/rea-native-ui "$packageRoot/bridge/native/"
+    ''
+  );
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
-  doInstallCheck = true;
+  doInstallCheck = canExecute;
+
+  passthru.tests = lib.optionalAttrs (withNativePty && canExecute) {
+    smoke = callPackage ./smoke-test.nix {
+      inherit (finalAttrs) nodejs;
+      rea = finalAttrs.finalPackage;
+    };
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^rea-agents-([0-9]+\\.[0-9]+\\.[0-9]+)$"
+    ];
+  };
 
   meta = {
     description = "Reverse engineer anything from the terminal or agent with one CLI and MCP server";
     homepage = "https://github.com/morluto/rea";
+    changelog = "https://github.com/morluto/rea/releases/tag/rea-agents-${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ johnrtitor ];
     mainProgram = "rea";
+    outputsToInstall = [ "out" ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # EVMole and other locked WASM assets.
+      binaryNativeCode # The locked @napi-rs/lzma platform binding.
+    ];
   };
 })
diff --git a/pkgs/by-name/re/rea/smoke-test.mjs b/pkgs/by-name/re/rea/smoke-test.mjs
new file mode 100644
index 000000000000..8c7b89f92b9b
--- /dev/null
+++ b/pkgs/by-name/re/rea/smoke-test.mjs
@@ -0,0 +1,146 @@
+import assert from "node:assert/strict";
+import { spawnSync } from "node:child_process";
+import { accessSync, constants, realpathSync, writeFileSync } from "node:fs";
+import { createRequire } from "node:module";
+import { join } from "node:path";
+
+const [output, skills] = process.argv.slice(2);
+const packageRoot = join(output, "lib/node_modules/rea-agents");
+const rea = join(output, "bin/rea");
+const reaScript = join(packageRoot, "scripts/rea.mjs");
+const requireFromRea = createRequire(join(packageRoot, "package.json"));
+const { version } = requireFromRea("./package.json");
+const env = { ...process.env, PATH: "", REA_MCP_INPUT_SCHEMA_PROFILE: "compact" };
+
+function run(executable, args, expectedStatus = 0) {
+  const result = spawnSync(executable, args, {
+    env,
+    encoding: "utf8",
+    timeout: 30_000,
+    maxBuffer: 8 * 1024 * 1024,
+  });
+  if (result.error) throw result.error;
+  assert.equal(result.status, expectedStatus, [result.stdout, result.stderr].join("\n"));
+  return result.stdout;
+}
+
+if (process.platform === "darwin") {
+  const pty = "@lydell/node-pty-darwin-" + process.arch;
+  accessSync(join(packageRoot, "node_modules", pty, "spawn-helper"), constants.X_OK);
+  const processHelper = join(packageRoot, "bridge/process/rea-process-token-reader");
+  const { results } = JSON.parse(run(processHelper, ["--identities", String(process.pid)]));
+  assert.equal(results.length, 1);
+  assert.equal(results[0].pid, process.pid);
+  assert.equal(results[0].state, "readable");
+  accessSync(join(packageRoot, "bridge/native/rea-native-ui"), constants.X_OK);
+  env.DEVELOPER_DIR = join(process.env.HOME, "no-toolchain");
+
+  // The largest Int32 exceeds Darwin's PID range. The helper rejects it
+  // before checking window or accessibility permissions.
+  const failure = JSON.parse(
+    run(
+      process.execPath,
+      [
+        reaScript,
+        "observe-native-ui",
+        process.execPath,
+        "--pid",
+        String(2 ** 31 - 1),
+        "--window-id",
+        "1",
+        "--json",
+      ],
+      1,
+    ),
+  );
+  assert.equal(failure.code, "invalid_request", JSON.stringify(failure));
+  assert.ok(
+    failure.details.issues.some(({ path, message }) =>
+      path[0] === "pid" && message.startsWith("pid-not-application:"),
+    ),
+    JSON.stringify(failure),
+  );
+}
+
+for (const name of ["rea", "rea-agents"])
+  assert.equal(run(join(output, "bin", name), ["--version"]).trim(), version);
+
+const { Client } = requireFromRea("@modelcontextprotocol/client");
+const { StdioClientTransport } = requireFromRea("@modelcontextprotocol/client/stdio");
+const client = new Client({ name: "nixpkgs-smoke", version: "1" });
+const transport = new StdioClientTransport({
+  command: rea,
+  args: ["mcp"],
+  env,
+});
+try {
+  await client.connect(transport, { timeout: 30_000 });
+  assert.equal(client.getServerVersion()?.version, version);
+  const { tools } = await client.listTools(undefined, { timeout: 30_000 });
+  assert.ok(tools.length > 0);
+} finally {
+  await client.close();
+}
+
+const skill = "share/skills/rea/reverse-engineer-anything";
+assert.equal(
+  realpathSync(join(packageRoot, "skills/reverse-engineer-anything")),
+  join(skills, skill),
+);
+accessSync(join(skills, skill, "SKILL.md"));
+accessSync(join(skills, skill, "references"));
+accessSync(join(skills, "share/licenses/rea/LICENSE"));
+assert.throws(() => requireFromRea.resolve("frida"), { code: "MODULE_NOT_FOUND" });
+
+const setup = JSON.parse(run(rea, ["setup", "--client", "codex", "--dry-run", "--json"]));
+assert.ok(setup.plannedActions.some(({ kind }) => kind === "install_skill"));
+
+const { compressSync, decompressSync } = requireFromRea("@napi-rs/lzma/xz");
+const sample = Buffer.from("REA packaging smoke test");
+assert.deepEqual(decompressSync(compressSync(sample)), sample);
+
+const ptyArguments = ["-e", "if (!process.stdout.isTTY) process.exit(1); console.log('nixpkgs-pty')"];
+if (process.platform === "darwin") {
+  // REA's capture command needs /bin/ps, which the Darwin sandbox blocks.
+  // Test the packaged PTY addon and its spawn helper directly.
+  const { spawn } = requireFromRea("@lydell/node-pty");
+  const pty = spawn(process.execPath, ptyArguments, {
+    cwd: env.HOME,
+    env,
+    name: "xterm",
+  });
+  let transcript = "";
+  pty.onData((data) => {
+    transcript += data;
+  });
+  const { exitCode } = await new Promise((resolve, reject) => {
+    const deadline = setTimeout(() => {
+      reject(new Error("PTY command timed out"));
+      pty.kill();
+    }, 10_000);
+    pty.onExit((status) => {
+      clearTimeout(deadline);
+      resolve(status);
+    });
+  });
+  assert.equal(exitCode, 0);
+  assert.match(transcript, /nixpkgs-pty/);
+} else {
+  const scenario = join(env.HOME, "scenario.json");
+  writeFileSync(
+    scenario,
+    JSON.stringify({
+      executable: process.execPath,
+      arguments: ptyArguments,
+      timeout_ms: 10_000,
+    }),
+  );
+  // Exercise the same direct Node entry point that setup puts in MCP registrations.
+  const { normalized_result: capture } = JSON.parse(
+    run(process.execPath, [reaScript, "capture-process", scenario, "--json"]),
+  );
+  assert.equal(capture.manifest.pty_backend, "node-pty");
+  assert.equal(capture.exit.code, 0);
+  assert.equal(capture.settlement.state, "quiesced");
+  assert.match(capture.frames.map(({ data }) => data).join(""), /nixpkgs-pty/);
+}
diff --git a/pkgs/by-name/re/rea/smoke-test.nix b/pkgs/by-name/re/rea/smoke-test.nix
new file mode 100644
index 000000000000..a676bd2952aa
--- /dev/null
+++ b/pkgs/by-name/re/rea/smoke-test.nix
@@ -0,0 +1,13 @@
+{
+  runCommand,
+  lib,
+  nodejs,
+  rea,
+}:
+
+runCommand "rea-smoke-test" { } ''
+  export HOME="$TMPDIR/home"
+  mkdir -p "$HOME"
+  ${lib.getExe nodejs} ${./smoke-test.mjs} ${rea} ${rea.skills}
+  touch "$out"
+''
