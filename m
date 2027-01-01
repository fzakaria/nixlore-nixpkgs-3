From: "Sha1rholder" <main@sha1.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refactor deepseek-harness packaging; bump to v0.4.1-alpha.2
Date: Fri, 01 Jan 2027 14:51:11 +0000
Message-ID: <610180.patch.3036c84ff437@nixpkgs.nixlore.dev>
In-Reply-To: <610180@nixpkgs.nixlore.dev>
References: <610180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610180/commits/3036c84ff437a69a446d3bd3654361cac5d84d66
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: google antigravity gemini-neon
---
 .../expose-internals-profile-resolution.patch |  50 -----
 pkgs/by-name/de/deepseek-harness/package.nix  | 173 ++++++++++++++----
 2 files changed, 142 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/de/deepseek-harness/expose-internals-profile-resolution.patch

diff --git a/pkgs/by-name/de/deepseek-harness/expose-internals-profile-resolution.patch b/pkgs/by-name/de/deepseek-harness/expose-internals-profile-resolution.patch
deleted file mode 100644
index 0104c3b3ec6c..000000000000
--- a/pkgs/by-name/de/deepseek-harness/expose-internals-profile-resolution.patch
+++ /dev/null
@@ -1,50 +0,0 @@
---- a/packages/boot/app-boot/src/profile-resolution/resolver.ts
-+++ b/packages/boot/app-boot/src/profile-resolution/resolver.ts
-@@ -517,20 +517,39 @@
-   }
- }
-
-+// Prefer a plain internal require when the launcher passes
-+// --expose-internals, falling back to the native addon otherwise.
-+// node-addon-require-builtin's binary scan does not recognize
-+// toolchain-built Node (e.g. nixpkgs) and fails every profile boot with
-+// Unsupported/no-getter. The dsh wrapper always passes the flag.
-+// Mirrors vendor/loader's requireInternal. Drop once upstream branches on
-+// execArgv here.
-+function requireInternalOrAddon(
-+  load: (moduleId: string) => unknown,
-+  moduleId: string,
-+): unknown {
-+  if (process.execArgv.includes('--expose-internals')) {
-+    try {
-+      return load(moduleId)
-+    } catch {}
-+  }
-+  const addon = load('node-addon-require-builtin') as { requireBuiltin(moduleId: string): unknown }
-+  return addon.requireBuiltin(moduleId)
-+}
-+
- function internalModules(): InternalModules {
-   const require = createRequire(import.meta.url)
--  const addon = require('node-addon-require-builtin') as { requireBuiltin(moduleId: string): unknown }
--  const esmModule = addon.requireBuiltin('internal/modules/esm/loader') as {
-+  const esmModule = requireInternalOrAddon(require, 'internal/modules/esm/loader') as {
-     getOrInitializeCascadedLoader(): ModuleLoaderV1 | ModuleLoaderV2
-   }
--  const cjsModule = addon.requireBuiltin('internal/modules/cjs/loader') as { Module: CommonJsModule }
--  const cjsHelpers = addon.requireBuiltin('internal/modules/helpers') as {
-+  const cjsModule = requireInternalOrAddon(require, 'internal/modules/cjs/loader') as { Module: CommonJsModule }
-+  const cjsHelpers = requireInternalOrAddon(require, 'internal/modules/helpers') as {
-     getCjsConditions(): ReadonlySet<string>
-   }
--  const esmUtils = addon.requireBuiltin('internal/modules/esm/utils') as {
-+  const esmUtils = requireInternalOrAddon(require, 'internal/modules/esm/utils') as {
-     getDefaultConditions(): readonly string[]
-   }
--  const esmResolve = addon.requireBuiltin('internal/modules/esm/resolve') as {
-+  const esmResolve = requireInternalOrAddon(require, 'internal/modules/esm/resolve') as {
-     defaultResolve(
-       specifier: string,
-       context: { parentURL?: string; conditions?: readonly string[] },
-     ): ResolveResult
-   }
diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index f4f2c12a39d1..52be574a4eb3 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  autoPatchelfHook,
+  bashInteractive,
   bubblewrap,
   curl,
   fetchFromGitHub,
@@ -10,19 +12,52 @@
   pnpm_11,
   pnpmBuildHook,
   pnpmConfigHook,
+  ripgrep,
   runCommand,
+  writeShellScript,
+  xdg-user-dirs,
+  xdg-utils,
+  zlib,
   nix-update-script,
   testers,
 }:
 
 let
+  nodeArch =
+    {
+      x86_64 = "x64";
+      aarch64 = "arm64";
+    }
+    .${stdenv.hostPlatform.parsed.cpu.name}
+      or (throw "Unsupported CPU architecture: ${stdenv.hostPlatform.parsed.cpu.name}");
+
+  hostPlatformId = "${stdenv.hostPlatform.parsed.kernel.name}-${nodeArch}";
+
   runtimePath = lib.makeBinPath (
     [ pnpm_11 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
   );
+
+  # Minimal desktops may not initialize user-dirs.dirs. Respect existing
+  # configurations, including an explicitly disabled Documents directory.
+  # Remove this helper and the workspace controller patch once upstream
+  # resolves https://github.com/deepseek-ai/deepseek-harness/discussions/16218
+  documentsDirectory = writeShellScript "dsh-documents-directory" ''
+    if [[ -f "''${XDG_CONFIG_HOME:-$HOME/.config}/user-dirs.dirs" ]]; then
+      directory="$(${lib.getExe' xdg-user-dirs "xdg-user-dir"} DOCUMENTS)" || exit 1
+      # A disabled directory resolves to $HOME/ with a trailing slash, which
+      # defeats the controller's string comparison. Report it as unavailable.
+      if [[ "$directory" -ef "$HOME" ]]; then
+        exit 0
+      fi
+    else
+      directory="$HOME/Documents"
+    fi
+    printf '%s\n' "$directory"
+  '';
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
-  version = "0.3.0-rc.4";
+  version = "0.4.1-alpha.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -31,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "deepseek-ai";
     repo = "deepseek-harness";
     tag = "dsh-v${finalAttrs.version}";
-    hash = "sha256-3jbAPnPdRI7RNo4X8sfSAkcPoTODgWOyXV/hmO30bCE=";
+    hash = "sha256-VuXfn5coB0vSNC71dRz7khBg7muJTR/ka9lNhyYYcE0=";
 
     # Capture the commit hash at fetch time to avoid git build dependency
     leaveDotGit = true;
@@ -42,22 +77,42 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  # internalModules() calls node-addon-require-builtin unconditionally, but
-  # its binary scan does not recognize toolchain-built Node
-  # (Unsupported/no-getter), breaking every `dsh --profile …` boot. Prefer a
-  # plain require under --expose-internals (which the wrapper below passes).
-  patches = [
-    ./expose-internals-profile-resolution.patch
-  ];
+  postPatch = ''
+    # internalModules() calls node-addon-require-builtin unconditionally, but its
+    # binary scan does not recognize toolchain-built Node (Unsupported/no-getter),
+    # breaking every `dsh --profile …` boot. The wrapper below always passes
+    # --expose-internals, so plain require() works directly.
+    substituteInPlace packages/boot/app-boot/src/profile-resolution/resolver.ts \
+      --replace-fail "const addon = require('node-addon-require-builtin') as { requireBuiltin(moduleId: string): unknown }" \
+        "const addon = { requireBuiltin: (moduleId: string): unknown => require(moduleId) }"
+
+    # The persistent PTY shell fails to start on NixOS because it defaults to /bin/bash.
+    # Remove when https://github.com/deepseek-ai/deepseek-harness/discussions/1913 is solved.
+    substituteInPlace packages/terminal/terminal-bash/src/config.ts \
+      --replace-fail "export const DEFAULT_BASH_SHELL = '/bin/bash'" \
+        "export const DEFAULT_BASH_SHELL = '${lib.getExe bashInteractive}'"
+
+    # Use nixpkgs ripgrep instead of the bundled prebuilt binary from @vscode/ripgrep.
+    substituteInPlace packages/util/ripgrep/src/index.ts \
+      --replace-fail "const dependency = (await import('@vscode/ripgrep')).rgPath" \
+        "const dependency = '${lib.getExe ripgrep}'"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Ensure default workspace resolution works on minimal Linux installs without user-dirs.dirs.
+    substituteInPlace packages/api/workspace-controller/src/default-directory.ts \
+      --replace-fail "run('xdg-user-dir', ['DOCUMENTS']" \
+        "run('${documentsDirectory}', []"
+  '';
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-oevol6kvPwPsUuzVAzCaDhCf92OFB+hgJVa/0a/0GBg=";
+    hash = "sha256-Y5a8Ya1jj5RNGGzD60rYfq9Hi3QBUCwrKDf1uRhhqEI=";
   };
 
   nativeBuildInputs = [
+    autoPatchelfHook
     nodejs_24
     pnpmConfigHook
     pnpmBuildHook
@@ -65,41 +120,88 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
   ];
 
+  buildInputs = [
+    stdenv.cc.cc.lib
+    zlib
+  ];
+
+  pnpmBuildScript = "build:official";
+  # Emit all runtime artifacts and stage CLI docs while skipping test/script aggregate typechecks.
+  pnpmBuildFlags = [
+    "--scope"
+    "artifacts"
+  ];
+
+  # tsrs (used by `build`) ships an FHS-linked native binary that cannot
+  # execute in the Nix sandbox. Select the pure-JS TypeScript compiler instead.
   preBuild = ''
+    export DSH_TYPESCRIPT_COMPILER=typescript6
     export DSH_CLIENT_COMMIT_HASH=$(cat $src/.git-commit)
-    export DSH_CLIENT_BUILD_PROFILE="official";
+    if (( NIX_BUILD_CORES > 0 )); then
+      export DSH_GATE_CONCURRENCY=$NIX_BUILD_CORES
+    fi
+  '';
+
+  # `build:official` passes `--host-addon-only` to native/system/scripts/build.ts,
+  # which builds flock (system.node) but skips the Linux Landlock sandbox launcher.
+  postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p "native/system/packages/${hostPlatformId}/bin"
+    "$CC" -std=c11 -Os -Wall -Wextra -Werror \
+      -o "native/system/packages/${hostPlatformId}/bin/landlock-run" \
+      native/system/packages/entry/src/main.c
   '';
 
-  # The root 'build' script runs both 'build:lib' and 'build:web'
-  # pnpmBuildHook runs 'pnpm run build' by default
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/libexec/dsh
-    cp -r . $out/libexec/dsh/
-
-    # The .git-commit marker only feeds the build-time commit stamp.
-    rm -f $out/libexec/dsh/.git-commit
+    # Reinstall only production dependencies reachable from @deepseek-ai/dsh.
+    # Dropping devDependencies and non-CLI apps (desktop, website, benchmarks)
+    # avoids shipping build/test toolchains and greatly reduces closure size.
+    find . -name node_modules -type d -prune -exec rm -rf {} +
+    pnpm install \
+      --offline \
+      --ignore-scripts \
+      --frozen-lockfile \
+      --prod \
+      --filter=@deepseek-ai/dsh... \
+      --config.allow-unused-patches=true
 
-    # Drop dangling symlinks from optional cross-platform packages.
-    find $out/libexec/dsh/node_modules/.pnpm -type l ! -exec test -e {} \; -delete
+    mkdir -p "$out/libexec/dsh/apps"
+    cp -a package.json pnpm-workspace.yaml node_modules native packages vendor "$out/libexec/dsh/"
+    cp -a apps/cli apps/web "$out/libexec/dsh/apps/"
+    find "$out/libexec/dsh" -xtype l -delete
 
-    # Mirror workspace packages to the root node_modules so the loader's bare import() resolves.
+    # Drop foreign-platform prebuilds and unused prebuilt binaries so autoPatchelfHook
+    # only inspects host-native ELF files.
     shopt -s nullglob
-    store_scopes=("$out/libexec/dsh/node_modules/.pnpm/node_modules/"@*/)
-    for scope in "''${store_scopes[@]}"; do
-      scope_name=$(basename "$scope")
-      mkdir -p "$out/libexec/dsh/node_modules/$scope_name"
-      for pkg in "$scope"*; do
-        # -n: do not dereference an existing symlink-to-dir
-        ln -sfn "../.pnpm/node_modules/$scope_name/$(basename "$pkg")" \
-          "$out/libexec/dsh/node_modules/$scope_name/$(basename "$pkg")"
-      done
+    for prebuilds in "$out/libexec/dsh/node_modules/.pnpm/node-pty@"*/node_modules/node-pty/prebuilds; do
+      find "$prebuilds" -mindepth 1 -maxdepth 1 ! -name "${hostPlatformId}" -exec rm -rf {} +
+    done
+    rm -rf "$out/libexec/dsh/node_modules/.pnpm/@koromix+koffi-"*/node_modules/@koromix/koffi-*/musl_*
+    rm -f "$out/libexec/dsh/node_modules/.pnpm/@vscode+ripgrep-"*/node_modules/@vscode/ripgrep-*/bin/rg
+
+    # Mirror hoisted packages to the root node_modules so the loader's bare import()
+    # and transitive workspace imports (e.g. zod from generated typert.host.js) resolve.
+    for entry in "$out/libexec/dsh/node_modules/.pnpm/node_modules/"*; do
+      name=$(basename "$entry")
+      if [[ "$name" == @* ]]; then
+        mkdir -p "$out/libexec/dsh/node_modules/$name"
+        for pkg in "$entry/"*; do
+          pkg_name=$(basename "$pkg")
+          # -n: do not dereference an existing symlink-to-dir
+          ln -sfn "../.pnpm/node_modules/$name/$pkg_name" \
+            "$out/libexec/dsh/node_modules/$name/$pkg_name"
+        done
+      elif [[ ! -e "$out/libexec/dsh/node_modules/$name" ]]; then
+        ln -sfn ".pnpm/node_modules/$name" \
+          "$out/libexec/dsh/node_modules/$name"
+      fi
     done
 
     # --expose-internals is required by the HMR service and the loader's internal module loader
     makeBinaryWrapper ${nodejs_24}/bin/node $out/bin/dsh \
       --prefix PATH : ${runtimePath} \
+      ${lib.optionalString stdenv.hostPlatform.isLinux "--suffix PATH : ${lib.makeBinPath [ xdg-utils ]}"} \
       --add-flags "--expose-internals $out/libexec/dsh/apps/cli/lib/bin.js"
 
     runHook postInstall
@@ -145,8 +247,15 @@ stdenv.mkDerivation (finalAttrs: {
               cat server.log >&2
               exit 1
             fi
+            if grep -q 'did not activate' server.log; then
+              echo "dsh web profile booted with inactive entries" >&2
+              cat server.log >&2
+              exit 1
+            fi
             echo "✓ Found launch URL on server logs ($launch_url)"
-            curl --fail --silent --show-error --location -c cookies.txt "$launch_url" | grep -q '<!doctype html>'
+            html=$(curl --fail --silent --show-error --location -c cookies.txt "$launch_url")
+            grep -q '<!doctype html>' <<<"$html"
+            grep -q '<title>DeepSeek Harness</title>' <<<"$html"
             touch $out
           '';
     };
@@ -160,6 +269,7 @@ stdenv.mkDerivation (finalAttrs: {
       UI and is extended through workspace plugins.
     '';
     homepage = "https://github.com/deepseek-ai/deepseek-harness";
+    changelog = "https://github.com/deepseek-ai/deepseek-harness/releases/tag/dsh-v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "dsh";
     platforms = [
@@ -168,6 +278,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       Dietr1ch
+      Sha1rholder
       tlvince
     ];
   };
