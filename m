From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rea: add package smoke tests
Date: Sat, 12 Dec 2026 20:05:26 +0000
Message-ID: <601512.patch.a56543b55a69@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/a56543b55a69026377525cffac27baf7935536b6
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/package.nix    |   7 ++
 pkgs/by-name/re/rea/smoke-test.mjs | 146 +++++++++++++++++++++++++++++
 pkgs/by-name/re/rea/smoke-test.nix |  13 +++
 3 files changed, 166 insertions(+)
 create mode 100644 pkgs/by-name/re/rea/smoke-test.mjs
 create mode 100644 pkgs/by-name/re/rea/smoke-test.nix

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index 56e0a501a06a..3ba41dcf4964 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -137,6 +137,13 @@ buildNpmPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = canExecute;
 
+  passthru.tests = lib.optionalAttrs (withNativePty && canExecute) {
+    smoke = callPackage ./smoke-test.nix {
+      inherit (finalAttrs) nodejs;
+      rea = finalAttrs.finalPackage;
+    };
+  };
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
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
