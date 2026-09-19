From: "Samuel Lair" <lair001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] theme-forge-nebular-fusion: init at 0.9.0
Date: Sat, 19 Sep 2026 16:20:44 +0000
Message-ID: <564975.patch.3471614e8b9e@nixpkgs.nixlore.dev>
In-Reply-To: <564975@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975/commits/3471614e8b9e9d007fce8e8e7e69cc087cc163ee
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../observations.mjs                          |  50 ++++
 .../th/theme-forge-nebular-fusion/package.nix | 281 ++++++++++++++++++
 .../theme-forge-nebular-fusion/smoke-test.py  | 100 +++++++
 3 files changed, 431 insertions(+)
 create mode 100644 pkgs/by-name/th/theme-forge-nebular-fusion/observations.mjs
 create mode 100644 pkgs/by-name/th/theme-forge-nebular-fusion/package.nix
 create mode 100644 pkgs/by-name/th/theme-forge-nebular-fusion/smoke-test.py

diff --git a/pkgs/by-name/th/theme-forge-nebular-fusion/observations.mjs b/pkgs/by-name/th/theme-forge-nebular-fusion/observations.mjs
new file mode 100644
index 000000000000..535b44491592
--- /dev/null
+++ b/pkgs/by-name/th/theme-forge-nebular-fusion/observations.mjs
@@ -0,0 +1,50 @@
+// Writes the nebular-build-observations-v1 document that upstream's
+// tools/create-build-inputs.mjs turns into a nix-source build authority.
+// Usage: node observations.mjs <output.json>
+// All locators come from the environment set by package.nix.
+import { createHash } from "node:crypto";
+import { writeFileSync } from "node:fs";
+
+const env = (name) => {
+  const value = process.env[name];
+  if (!value) throw new Error(`observations: ${name} is not set`);
+  return value;
+};
+// Upstream wants a 64-hex producer identity per component; use the store path.
+const producer = (path) => createHash("sha256").update(path).digest("hex");
+
+const component = (name) => ({
+  root: env(`nebularComponent_${name}_root`),
+  sourceRoot: env(`nebularComponent_${name}_src`),
+  producer: producer(env(`nebularComponent_${name}_out`)),
+});
+
+const observations = {
+  schema: "nebular-build-observations-v1",
+  mode: "nix-source",
+  target: env("nebularTarget"),
+  sourceRoot: env("nebularSourceRoot"),
+  components: {
+    burst: component("burst"),
+    loom: component("loom"),
+    solar: component("solar"),
+  },
+  toolchains: {
+    node: env("nebularNode"),
+    npm: env("nebularNpm"),
+    rust: env("nebularRustc"),
+    cargo: env("nebularCargo"),
+    compiler: env("nebularCompiler"),
+    linker: env("nebularLinker"),
+    pkgConfig: env("nebularPkgConfig"),
+    systemLibraries: env("nebularSystemLibraries"),
+  },
+  execution: {
+    frontendModules: env("nebularFrontendModules"),
+    previewModules: env("nebularPreviewModules"),
+    // Must equal the derivation's env, which compiles it into the app.
+    environment: { NEBULAR_WEBP_MAGICK: env("NEBULAR_WEBP_MAGICK") },
+  },
+};
+
+writeFileSync(process.argv[2], JSON.stringify(observations, null, 2) + "\n", { flag: "wx" });
diff --git a/pkgs/by-name/th/theme-forge-nebular-fusion/package.nix b/pkgs/by-name/th/theme-forge-nebular-fusion/package.nix
new file mode 100644
index 000000000000..413c36830b12
--- /dev/null
+++ b/pkgs/by-name/th/theme-forge-nebular-fusion/package.nix
@@ -0,0 +1,281 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs_22,
+  cargo-tauri,
+  pkg-config,
+  python3,
+  runCommand,
+  writeText,
+  nix-update-script,
+  makeBinaryWrapper,
+  wrapGAppsHook3,
+  glib-networking,
+  webkitgtk_4_1,
+  gtk3,
+  imagemagick,
+  libsoup_3,
+  openssl,
+  theme-forge-stellar-burst,
+  theme-forge-stellar-loom,
+  theme-forge-solar-sail,
+}:
+
+let
+  nodejs = nodejs_22;
+
+  targets = {
+    aarch64-darwin = "aarch64-apple-darwin";
+    aarch64-linux = "aarch64-unknown-linux-gnu";
+    x86_64-linux = "x86_64-unknown-linux-gnu";
+  };
+
+  # node_modules trees for the two lockfiles that are not the app's own.
+  lockedNodeModules =
+    {
+      name,
+      src,
+      hash,
+    }:
+    stdenv.mkDerivation {
+      inherit name src;
+      npmDeps = fetchNpmDeps {
+        name = "${name}-npm-deps";
+        inherit src hash;
+      };
+      nativeBuildInputs = [
+        nodejs
+        npmHooks.npmConfigHook
+      ];
+      npmFlags = [ "--ignore-scripts" ];
+      dontBuild = true;
+      dontFixup = true;
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out
+        cp -RL node_modules $out/
+        # Upstream stages these trees only without .bin and .cache entries.
+        find $out \( -name .bin -o -name .cache \) -prune -exec rm -rf {} +
+        runHook postInstall
+      '';
+    };
+
+  rasterModules = lockedNodeModules {
+    name = "tfsb-raster-resvg-modules";
+    src = "${theme-forge-stellar-burst.src}/packages/tfsb-raster-resvg";
+    hash = "sha256-4u+Pc4VYI9beKR06AEiGzUxmQNnQSKXc2CKTjJDtmyY=";
+  };
+
+  systemLibraries = writeText "theme-forge-nebular-fusion-system-libraries" (
+    lib.concatMapStringsSep "\n" toString (
+      lib.optionals stdenv.hostPlatform.isLinux [
+        gtk3
+        webkitgtk_4_1
+        libsoup_3
+        openssl
+      ]
+    )
+    + "\n"
+  );
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "theme-forge-nebular-fusion";
+  version = "0.9.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Knowledge-Forge-AI";
+    repo = "theme-forge-nebular-fusion";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cTcjJ1L0L3xgGveB8BTns9s4jngikW4XILI0ziGOzuU=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
+  cargoHash = "sha256-U4G9UR3PwArVofzP//BUQPkHpuBQk/bshpmrqYTr5Hc=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-/mk1cNBUy9+HH7bDQasv/sOih/y2RbTCXXxb0VjPKvI=";
+  };
+  npmFlags = [ "--ignore-scripts" ];
+
+  previewModules = lockedNodeModules {
+    name = "${finalAttrs.pname}-preview-modules";
+    src = "${finalAttrs.src}/loom-preview-source";
+    hash = "sha256-ZtIDGMqbVFS/CCRl4z5my9XCqL7zPeuiGeePz7PBPMg=";
+  };
+
+  # authenticated-inputs/ holds upstream's packed component tarballs and
+  # build-only tooling archives; the components come from nixpkgs instead.
+  # The embedded sidecar runtime is nixpkgs' Node.js, which a nix-source build
+  # measures and records itself.
+  postPatch = ''
+    rm -r authenticated-inputs
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeBinaryWrapper ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    gtk3
+    libsoup_3
+    openssl
+    webkitgtk_4_1
+  ];
+
+  env = {
+    NEBULAR_BUILD_MODE = "nix-source";
+    # WebP export looks here first; upstream records it in the build inputs.
+    NEBULAR_WEBP_MAGICK = lib.getExe' imagemagick "magick";
+    nebularTarget = targets.${stdenv.hostPlatform.system};
+    nebularNode = lib.getExe nodejs;
+    nebularNpm = "${nodejs}/lib/node_modules/npm/bin/npm-cli.js";
+    nebularRustc = lib.getExe' rustPlatform.rust.rustc "rustc";
+    nebularCargo = lib.getExe' rustPlatform.rust.cargo "cargo";
+    nebularPkgConfig = lib.getExe' pkg-config "pkg-config";
+    nebularSystemLibraries = "${systemLibraries}";
+    nebularComponent_burst_out = "${theme-forge-stellar-burst}";
+    nebularComponent_burst_src = "${theme-forge-stellar-burst.src}";
+    nebularComponent_loom_out = "${theme-forge-stellar-loom}";
+    nebularComponent_loom_src = "${theme-forge-stellar-loom.src}";
+    nebularComponent_solar_out = "${theme-forge-solar-sail}";
+    nebularComponent_solar_src = "${theme-forge-solar-sail.src}";
+  };
+
+  tauriBuildFlags = [
+    "--config"
+    # Run upstream's source frontend entry point from the app root; Tauri would
+    # otherwise pick the prepared src-tauri/loom-payload package as the frontend.
+    (builtins.toJSON {
+      build.beforeBuildCommand = ''cd "$nebularStudioRoot" && node tools/source-frontend-build.mjs'';
+    })
+  ];
+
+  preBuild = ''
+    export nebularStudioRoot="$PWD"
+    inputs="$NIX_BUILD_TOP/nebular-inputs"
+    mkdir -p "$inputs"
+
+    # Clean source projection: no generated, private or dependency trees.
+    export nebularSourceRoot="$inputs/source"
+    mkdir "$nebularSourceRoot"
+    tar -C "$NIX_BUILD_TOP/$sourceRoot" \
+      --exclude=./.git --exclude=./node_modules \
+      --exclude=./target --exclude=./dist --exclude=./src-tauri/target \
+      -cf - . | tar -C "$nebularSourceRoot" -xf -
+    chmod -R a-w "$nebularSourceRoot"
+
+    # Component output roots, composed from the nixpkgs packages.
+    nm=lib/node_modules/@knowledge-forge-ai
+    burstRoot="$inputs/burst"
+    cp -RL ${theme-forge-stellar-burst}/$nm/theme-forge-stellar-burst "$burstRoot"
+    chmod -R u+w "$burstRoot"
+    for f in native/directory-snapshot/src/directory_snapshot.c tools/build-directory-snapshot-native.mjs; do
+      install -Dm644 "$nebularComponent_burst_src/$f" "$burstRoot/$f"
+    done
+    mkdir -p "$burstRoot/packages"
+    cp -R "$nebularComponent_burst_src/packages/tfsb-raster-resvg" "$burstRoot/packages/"
+    chmod -R u+w "$burstRoot/packages"
+    cp -R ${rasterModules}/node_modules "$burstRoot/packages/tfsb-raster-resvg/node_modules"
+    export nebularComponent_burst_root="$burstRoot"
+    cp -RL ${theme-forge-stellar-loom}/$nm/theme-forge-stellar-loom "$inputs/loom"
+    export nebularComponent_loom_root="$inputs/loom"
+    cp -RL ${theme-forge-solar-sail}/$nm/theme-forge-solar-sail "$inputs/solar"
+    export nebularComponent_solar_root="$inputs/solar"
+    chmod -R a-w "$inputs/burst" "$inputs/loom" "$inputs/solar"
+
+    # Upstream copies these trees with their modes; Astro and Vite write caches into them.
+    cp -R ${finalAttrs.previewModules}/node_modules "$inputs/preview-modules"
+    chmod -R u+w "$inputs/preview-modules"
+    export nebularPreviewModules="$inputs/preview-modules"
+    cp -RL node_modules "$inputs/frontend-modules"
+    export nebularFrontendModules="$inputs/frontend-modules"
+    export nebularCompiler="$(type -P "$CC")"
+    export nebularLinker="$(type -P ld)"
+
+    node ${./observations.mjs} "$inputs/observations.json"
+    node tools/create-build-inputs.mjs "$inputs/observations.json" "$inputs/build-inputs.json"
+    export NEBULAR_BUILD_INPUTS="$inputs/build-inputs.json"
+
+    node tools/source-prepare-resources.mjs --build-inputs "$NEBULAR_BUILD_INPUTS"
+  '';
+
+  # The app authenticates the sidecar runtime (a copy of Node.js) and every
+  # payload file by the SHA-256 recorded at build time; fixup must not touch them.
+  dontStrip = true;
+  dontPatchELF = true;
+  dontPatchShebangs = true;
+  # Only the GUI executable is wrapped; the sidecar is spawned with a cleared
+  # environment from the GUI executable's directory.
+  dontWrapGApps = true;
+
+  # The Rust tests need prepared resources and a display.
+  doCheck = false;
+
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        makeWrapper "$out/Applications/Theme Forge Nebular Fusion.app/Contents/MacOS/theme-forge-nebular-fusion" "$out/bin/tfnf"
+      ''
+    else
+      ''
+        # The app resolves its resources at <prefix>/lib/theme-forge-nebular-fusion.
+        if [ ! -d "$out/lib/theme-forge-nebular-fusion" ]; then
+          mv "$out/lib/Theme Forge Nebular Fusion" "$out/lib/theme-forge-nebular-fusion"
+        fi
+        test -x "$out/bin/tfsb-studio-service"
+      '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapGApp "$out/bin/theme-forge-nebular-fusion"
+    ln -s theme-forge-nebular-fusion "$out/bin/tfnf"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.smoke =
+      let
+        app = finalAttrs.finalPackage;
+        paths =
+          if stdenv.hostPlatform.isDarwin then
+            {
+              service = "${app}/Applications/Theme Forge Nebular Fusion.app/Contents/MacOS/tfsb-studio-service";
+              payload = "${app}/Applications/Theme Forge Nebular Fusion.app/Contents/Resources/sidecar-payload";
+            }
+          else
+            {
+              service = "${app}/bin/tfsb-studio-service";
+              payload = "${app}/lib/theme-forge-nebular-fusion/sidecar-payload";
+            };
+      in
+      runCommand "${finalAttrs.pname}-smoke-test" { } ''
+        ${lib.getExe python3} ${./smoke-test.py} "${paths.service}" "${paths.payload}"
+        touch "$out"
+      '';
+  };
+
+  meta = {
+    description = "Desktop workbench for Theme Forge brand systems, themes and illustrations";
+    homepage = "https://github.com/Knowledge-Forge-AI/theme-forge-nebular-fusion";
+    changelog = "https://github.com/Knowledge-Forge-AI/theme-forge-nebular-fusion/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ lair001 ];
+    mainProgram = "tfnf";
+    platforms = builtins.attrNames targets;
+  };
+})
diff --git a/pkgs/by-name/th/theme-forge-nebular-fusion/smoke-test.py b/pkgs/by-name/th/theme-forge-nebular-fusion/smoke-test.py
new file mode 100644
index 000000000000..2066354491e1
--- /dev/null
+++ b/pkgs/by-name/th/theme-forge-nebular-fusion/smoke-test.py
@@ -0,0 +1,100 @@
+"""Exercise the packaged Nebular sidecar offline, the way the app launches it."""
+
+import hashlib
+import json
+import os
+from pathlib import Path
+import selectors
+import subprocess
+import sys
+import tempfile
+import time
+
+service = Path(sys.argv[1])
+payload = Path(sys.argv[2])
+
+
+def sha256(path):
+    return hashlib.sha256(path.read_bytes()).hexdigest()
+
+
+# The app authenticates the sidecar runtime and every payload file by SHA-256
+# before it spawns the service; fixup must not have changed any of them.
+manifest = json.loads((payload / "manifest.json").read_text())
+assert manifest["runtime"]["sha256"] == sha256(service), "sidecar runtime changed"
+assert manifest["runtime"]["size"] == service.stat().st_size, "sidecar runtime size changed"
+for record in manifest["files"]:
+    member = payload / record["path"]
+    assert member.is_file() and not member.is_symlink(), record["path"]
+    assert sha256(member) == record["sha256"], f"payload file changed: {record['path']}"
+print(f"Nebular: sidecar runtime and {len(manifest['files'])} payload files match the manifest")
+
+# Same command line, working directory and environment as sidecar/process.rs.
+with tempfile.TemporaryDirectory() as td:
+    work = Path(td)
+    pending = bytearray()
+    proc = subprocess.Popen(
+        [str(service), str(payload / manifest["entrypoint"])],
+        cwd=payload,
+        env={"LANG": "C", "LC_ALL": "C", "TZ": "UTC", "TMPDIR": str(work)},
+        stdin=subprocess.PIPE,
+        stdout=subprocess.PIPE,
+        stderr=subprocess.DEVNULL,
+    )
+    sel = selectors.DefaultSelector()
+    sel.register(proc.stdout, selectors.EVENT_READ)
+
+    def send(method, params, ident=None):
+        message = {"jsonrpc": "2.0", "method": method, "params": params}
+        if ident is not None:
+            message["id"] = ident
+        proc.stdin.write((json.dumps(message) + "\n").encode())
+        proc.stdin.flush()
+
+    def receive(ident, timeout=30):
+        deadline = time.monotonic() + timeout
+        while True:
+            while b"\n" in pending:
+                frame, _, rest = pending.partition(b"\n")
+                pending[:] = rest
+                message = json.loads(frame)
+                if message.get("id") == ident:
+                    assert "error" not in message, message
+                    return message["result"]
+            remaining = deadline - time.monotonic()
+            assert remaining > 0 and sel.select(remaining), f"{ident}: timed out"
+            chunk = os.read(proc.stdout.fileno(), 65536)
+            assert chunk, f"{ident}: service closed stdout"
+            pending.extend(chunk)
+
+    try:
+        send(
+            "initialize",
+            {
+                "protocol": "tfsb.studio",
+                "minVersion": "1.2",
+                "maxVersion": "1.2",
+                "client": {"name": "nixpkgs-smoke-test", "version": "1"},
+                "capabilities": {"progress": False, "cancellation": True},
+            },
+            "init",
+        )
+        init = receive("init")
+        # The checks sidecar/supervisor.rs applies before it adopts a session.
+        assert init["protocol"] == "tfsb.studio" and init["selectedVersion"] == "1.2", init
+        assert init["server"] == {"name": "tfsb-studio-service", "version": "0.1.0"}, init
+        nonce = init["sessionNonce"]
+        assert len(nonce) == 43, nonce
+        send("initialized", {"sessionNonce": nonce})
+        send("shutdown", {"sessionNonce": nonce}, "shutdown")
+        assert receive("shutdown") is None
+        send("exit", {})
+        proc.stdin.close()
+        assert proc.wait(timeout=30) == 0
+    finally:
+        sel.close()
+        if proc.poll() is None:
+            proc.kill()
+            proc.wait(timeout=10)
+        proc.stdout.close()
+print("Nebular: sidecar protocol 1.2 initialize and shutdown passed")
