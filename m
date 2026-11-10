From: "Darren Meehan" <hi@drn.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pi-bolt: init at 1.7.3
Date: Tue, 10 Nov 2026 14:24:57 +0000
Message-ID: <586143.patch.941f061a2d16@nixpkgs.nixlore.dev>
In-Reply-To: <586143@nixpkgs.nixlore.dev>
References: <586143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586143/commits/941f061a2d16de4370eadfbfb1159ecccf0ebae9
X-GitHub-Login: darrenmeehan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds pi-bolt, OpenSec's ahead-of-time compiled build of the pi coding agent
(Pi 1.11.0). The application is compiled from source here; the AOT engine
(patched Bun + WebKit) is only published as a signed binary, so it is fetched
as a fixed-output derivation and meta.sourceProvenance lists both fromSource
and binaryNativeCode. The in-tree precedent is pkgs/by-name/bu/bun.

npm deps are prefetched with fetchNpmDeps rather than resolved at eval time:
nixpkgs CI evaluates with allow-import-from-derivation disabled.

The build runs a biome-based generated-schema check that cannot pass without
npm lifecycle scripts, so it is skipped in postPatch; the generated files are
committed and tsc still compiles them.

Extensions can be compiled into the static heap image: `extensions` writes the
build-pi.sh --plugins manifest for them, and `passthru.withExtensions` builds a
variant with them compiled in. Without that, an extension is loaded from its
files at run time, where the JIT-off build interprets it; jitSupport asks for
--jit on instead.

`aotBytecodeLimit` sets BUN_JSC_maximumAOTCandidateBytecodeSize, the size above
which Bun leaves a function to the interpreter instead of compiling it (262144
by default). It is opt-in per build, because compiling a function that big takes
minutes and tens of GB: pi-agent-browser-native's entry module (282620 bytes)
then builds in 1m35s instead of 1m32s.

`cpu` picks the instruction set the AOT code is compiled for: null keeps
baseline on Linux (code for any CPU Bun runs on, which is what a binary cache
wants) and native on macOS, and `cpu = "native"` compiles for this CPU's AVX2
class, falling back to bytecode elsewhere.

Each extension is copied in with its package root and its dependency tree
rather than linked from the store: the build maps Pi's own packages with a
tsconfig beside the staged folder, and bun applies it to the files that are
there, not to where a symlink points. Entries are named, so each is a built-in
extension (`builtin:<name>`) that a run-time copy of it replaces. The root
tsconfig gains the older `@sinclair/typebox` name Pi's loader also resolves,
since the manifest build only maps the paths listed there.

linkedom, in the dependency tree of pi-task, loads node-canvas when it is
installed: an optional native addon nothing here builds, and one that makes the
bundler stop. The copied tree gets an empty canvas module in its place, so only
decoding an image fails, as it does without the addon.

The wrapper no longer sets JITI_FS_CACHE: setting it, to anything, makes pi
drop its own cache directory for jiti's shared temporary one, where a
transform written by another build can be picked up. The directory pi uses is
salted with the version in postPatch, because jiti reuses a cached transform
whenever the extension's source is unchanged, whatever produced it.

Built and tested on x86_64-linux, with and without compiled-in extensions:
versionCheckHook passes, --version reports `Pi-Bolt 1.7.3, Pi 1.11.0,
linux-x64-baseline, JIT off`, passthru.tests.aot confirms the AOT image is
mapped (BUN_AOT_VERBOSE=1; the engine from RUNTIME_STAMP 50b837c76c76e482 is
Bun 1.5+, which has no static heap to register), and a variant built with
extensions reports them as built-in extensions. An extension that reads its
own files at run time, or whose top-level bytecode is over the AOT candidate
limit, cannot be compiled in; those load from their files as before.

Upstream publishes aarch64 assets too, but nothing has been built there, so
meta.platforms is x86_64-linux only.

update.sh bumps the source, the three runtime hashes, RUNTIME_STAMP and
npmDepsHash; it follows the release tag prefix, now `pi-bolt-v`.

Changelog: https://github.com/opensec-git/Pi-Bolt/releases/tag/pi-bolt-v1.7.3

Assisted-by: Pi-Bolt (pi coding agent, deepseek-v4.1-flash-1017)
---
 pkgs/by-name/pi/pi-bolt/package.nix | 391 ++++++++++++++++++++++++++++
 pkgs/by-name/pi/pi-bolt/update.sh   |  47 ++++
 2 files changed, 438 insertions(+)
 create mode 100644 pkgs/by-name/pi/pi-bolt/package.nix
 create mode 100755 pkgs/by-name/pi/pi-bolt/update.sh

diff --git a/pkgs/by-name/pi/pi-bolt/package.nix b/pkgs/by-name/pi/pi-bolt/package.nix
new file mode 100644
index 000000000000..311a5eabd35d
--- /dev/null
+++ b/pkgs/by-name/pi/pi-bolt/package.nix
@@ -0,0 +1,391 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  fetchurl,
+  npmHooks,
+  nodejs,
+  patchelf,
+  autoPatchelfHook,
+  python3,
+  rsync,
+  libxcb,
+  ripgrep,
+  fd,
+  makeWrapper,
+  runCommand,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  # Off is the smallest and fastest start, but an extension left to load from
+  # its files then runs in JSC's interpreter instead of the JIT.
+  jitSupport ? false,
+  # Extension directories or entry files to compile into the executable.
+  extensions ? [ ],
+  # Bytecode size above which a function is left to the interpreter rather than
+  # compiled; Bun's default is 262144. Compiling a bigger one takes minutes and
+  # tens of GB of memory, so it is opt-in per build.
+  aotBytecodeLimit ? null,
+  # null: baseline on Linux (code for any CPU Bun runs on) and native on macOS.
+  # "native" compiles for this CPU's instruction set (AVX2 class on x86-64) and
+  # falls back to bytecode where it is not there: faster, but the executable
+  # then runs properly only on CPUs like this one.
+  cpu ? null,
+  # This package itself, which is where passthru.withExtensions gets the
+  # `.override` that re-calls this file with other extensions.
+  pi-bolt,
+}:
+let
+  inherit (stdenv) hostPlatform;
+  version = "1.7.3";
+
+  # Kept separate so update.sh can bump it like runtimeStamp.
+  npmDepsHash = "sha256-epEaFAsDTxtoE086W0s4oKK+sLgL5vNMd1xvI3jmqWA=";
+
+  # The AOT engine (patched Bun + WebKit) is released as a signed binary; the
+  # application is compiled from source against it. Its stamp is the release's
+  # RUNTIME_STAMP.
+  runtimeStamp = "50b837c76c76e482";
+  runtimeAssets = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.3/pi-bolt-runtime-linux-x64.tar.gz";
+      hash = "sha256-JWX/gUWWzoKqfxqtzzhX2bEXn6bQ1d97NfEN+WYAYYQ=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.3/pi-bolt-runtime-linux-arm64.tar.gz";
+      hash = "sha256-UNcYilxMq7/llPwlsHGN7SjkH5V4Y1WhtcHryn/Y93M=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v1.7.3/pi-bolt-runtime-darwin-arm64.tar.gz";
+      hash = "sha256-087U2yCV1h0q9+k9gyFhyx83fMz+1iaDop3yyKErrTw=";
+    };
+  };
+  runtimeSrc =
+    runtimeAssets.${hostPlatform.system}
+      or (throw "pi-bolt: unsupported platform ${hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pi-bolt";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "opensec-git";
+    repo = "Pi-Bolt";
+    tag = "pi-bolt-v${version}";
+    hash = "sha256-/dK3GBGyDC2ZhAEPg3HT92DJbDYdj5JweCjbGbFPOf4=";
+  };
+
+  inherit runtimeSrc;
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = npmDepsHash;
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    python3
+    rsync
+    makeWrapper
+  ]
+  ++ lib.optionals hostPlatform.isLinux [
+    patchelf
+    autoPatchelfHook
+  ];
+  buildInputs = lib.optionals hostPlatform.isLinux [ libxcb ];
+
+  npmRebuildFlags = [ "--ignore-scripts" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  postUnpack = ''
+    mkdir -p $TMPDIR/runtime
+    tar -xzf ${finalAttrs.runtimeSrc} --strip-components=1 -C $TMPDIR/runtime
+    chmod -R u+w $TMPDIR/runtime
+  ''
+  + lib.optionalString hostPlatform.isLinux ''
+    # The compile links against this, and rewriting the compiled executable
+    # afterwards would damage its AOT image.
+    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} $TMPDIR/runtime/bun
+  '';
+
+  # The build runs a biome-based schema check. The generated files are
+  # committed, and the npm deps are installed without lifecycle scripts, so
+  # biome's platform binary is not usable.
+  # Skip the check; tsc still compiles the committed generated files.
+  postPatch = ''
+    substituteInPlace packages/coding-agent/package.json \
+      --replace-fail 'npm run generate:start-schemas -- --check && ' ""
+
+    # jiti reuses a cached transform while the extension's source is unchanged,
+    # whatever produced it: a cache directory shared by two builds hands one
+    # Babel's output to the other and crashes Bun. Salt it with the version so
+    # a build only reads what it wrote.
+    substituteInPlace packages/coding-agent/src/core/extensions/loader.ts \
+      --replace-fail 'path.join(getAgentDir(), "cache", "jiti")' \
+      'path.join(getAgentDir(), "cache", "jiti", "${version}")'
+
+    # Pi's loader still resolves the older name for its own typebox, but the
+    # manifest build maps only the paths listed here, so a compiled-in
+    # extension that uses it would need a second copy installed instead.
+    python3 - <<'PY'
+    import json
+    with open("tsconfig.json") as handle:
+        config = json.load(handle)
+    config["compilerOptions"]["paths"]["@sinclair/typebox"] = ["./node_modules/typebox"]
+    with open("tsconfig.json", "w") as handle:
+        json.dump(config, handle, indent="\t")
+        handle.write("\n")
+    PY
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm run build:offline
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    patchShebangs scripts
+    mkdir -p $out/lib $out/bin $TMPDIR/plugins
+    # build-pi.sh compiles a manifest's folder along with the manifest, so each
+    # extension is put in a directory of its own beside it. What an extension's
+    # entries are is pi's rule (resolveExtensionEntries and what it collects).
+    python3 - $TMPDIR/plugins ${lib.escapeShellArgs (map (extension: "${extension}") extensions)} <<'PY'
+    import json, os, re, shutil, sys
+
+    def resolve(directory):
+        """Pi's rule: the package.json pi.extensions list, else index.ts/index.js, else its own .ts/.js files."""
+        manifest = os.path.join(directory, "package.json")
+        declared = []
+        if os.path.isfile(manifest):
+            with open(manifest) as handle:
+                declared = (json.load(handle).get("pi") or {}).get("extensions") or []
+        found = []
+        for entry in declared:
+            entry = os.path.join(directory, entry)
+            if os.path.isfile(entry):
+                found.append(entry)
+            elif os.path.isdir(entry) and os.path.realpath(entry) != os.path.realpath(directory):
+                found.extend(resolve(entry))
+        if not found:
+            found = [os.path.join(directory, name) for name in ("index.ts", "index.js")]
+            found = [entry for entry in found if os.path.isfile(entry)]
+        if not found:
+            found = sorted(
+                os.path.join(directory, name)
+                for name in os.listdir(directory)
+                if name.endswith((".ts", ".js")) and not name.startswith(".")
+            )
+        return found
+
+    def package_root(path):
+        """The directory of the package.json a file belongs to: an extension's imports can reach above its entry."""
+        directory = path if os.path.isdir(path) else os.path.dirname(path)
+        while True:
+            if os.path.isfile(os.path.join(directory, "package.json")):
+                return directory
+            parent = os.path.dirname(directory)
+            if parent == directory or os.path.basename(directory) == "node_modules":
+                return None
+            directory = parent
+
+    def dependencies(path):
+        """The node_modules a path resolves its own imports from, if it is inside one."""
+        directory = path if os.path.isdir(path) else os.path.dirname(path)
+        while directory != "/":
+            if os.path.basename(directory) == "node_modules":
+                return directory
+            directory = os.path.dirname(directory)
+        return None
+
+    out, extensions = sys.argv[1], sys.argv[2:]
+    imports, entries, roots = [], [], set()
+
+    for extension in extensions:
+        path = os.path.realpath(extension)
+        if not os.path.exists(path):
+            sys.exit(f"pi-bolt: {extension} does not exist")
+        found = [path] if os.path.isfile(path) else resolve(path)
+        if not found:
+            sys.exit(f"pi-bolt: {extension} has no extension entry")
+
+        manifest = os.path.join(path, "package.json")
+        package = None
+        if os.path.isfile(manifest):
+            with open(manifest) as handle:
+                package = json.load(handle).get("name")
+        # A file from a source tree is its own store path (`<hash>-name.ts`), and the
+        # hash must not end up in the built-in's name.
+        label = package or re.sub(
+            r"^[0-9a-z]{32}-", "", os.path.splitext(os.path.basename(path))[0]
+        )
+        roots.add(dependencies(path))
+
+        # A named entry is a built-in extension (`builtin:<name>`): it can be turned
+        # off, and a run-time copy of it replaces it rather than adding a second set
+        # of tools.
+        for entry in found:
+            name = re.sub(r"[^A-Za-z0-9._:-]", "-", label).strip("-")
+            if len(found) > 1:
+                name = f"{name}-{os.path.splitext(os.path.basename(entry))[0]}"
+            while name in [existing for existing, _ in entries]:
+                name = f"{name}-{len(entries)}"
+            variable = f"extension{len(entries)}"
+            copied = os.path.join(out, variable)
+            root = package_root(entry) or os.path.dirname(entry)
+            if not os.path.isdir(copied):
+                # Copied, not linked: the build maps Pi's own packages with a
+                # tsconfig beside the staged folder, and bun applies it to the files
+                # that are there, not to where a symlink points. The package root,
+                # because an extension's imports reach outside its own folder.
+                shutil.copytree(root, copied, symlinks=True)
+            relative = os.path.relpath(entry, root)
+            imports.append(f'import {variable} from "./{variable}/{relative}";')
+            entries.append((name, variable))
+
+    if entries:
+        roots.discard(None)
+        if len(roots) > 1:
+            sys.exit("pi-bolt: extensions from several node_modules trees: " + ", ".join(sorted(roots)))
+        if roots:
+            # The extensions' own dependencies, resolved as they are installed. Copied
+            # too: a dependency that imports one of Pi's packages needs the same
+            # mapping the extensions get.
+            tree = os.path.join(out, "node_modules")
+            shutil.copytree(roots.pop(), tree, symlinks=True)
+            # linkedom loads node-canvas for image decoding if it can; nothing here
+            # builds it, so the bundle gets an empty module rather than a missing one
+            # (only a <canvas> element needs it).
+            if not os.path.isdir(os.path.join(tree, "canvas")):
+                os.chmod(tree, 0o755)
+                os.makedirs(os.path.join(tree, "canvas"))
+                with open(os.path.join(tree, "canvas", "package.json"), "w") as handle:
+                    handle.write('{ "name": "canvas", "main": "index.js" }\n')
+                with open(os.path.join(tree, "canvas", "index.js"), "w") as handle:
+                    handle.write("module.exports = {};\n")
+        with open(os.path.join(out, "plugins.ts"), "w") as handle:
+            handle.write("".join(f"{line}\n" for line in imports))
+            handle.write("export default [\n")
+            for name, variable in entries:
+                handle.write(f'\t{{ name: "{name}", factory: {variable} }},\n')
+            handle.write("];\n")
+    PY
+
+    # copytree keeps the store's read-only modes; the build rsyncs this folder
+    # into Pi's tree and then removes the copy.
+    chmod -R u+rwX $TMPDIR/plugins
+
+    pluginArgs=()
+    if [ -f $TMPDIR/plugins/plugins.ts ]; then
+      pluginArgs=(--plugins $TMPDIR/plugins/plugins.ts)
+    fi
+
+    ${lib.optionalString (
+      aotBytecodeLimit != null
+    ) "export BUN_JSC_maximumAOTCandidateBytecodeSize=${toString aotBytecodeLimit}"}
+
+    PIBOLT_WORK=$TMPDIR/work \
+    PIBOLT_BUN=$TMPDIR/runtime/bun \
+    PIBOLT_RUNTIME_STAMP=${runtimeStamp} \
+    ./scripts/build-pi.sh \
+        --cpu ${
+          if cpu != null then
+            cpu
+          else if hostPlatform.isDarwin then
+            "native"
+          else
+            "baseline"
+        } \
+        --jit ${if jitSupport then "on" else "off"} \
+        "''${pluginArgs[@]}" \
+        --out $out/lib/pi-bolt
+
+    # No JITI_FS_CACHE: setting it, to anything, drops pi's own cache directory
+    # (loader.ts, salted above) for jiti's system-wide temporary one.
+    makeWrapper $out/lib/pi-bolt/pi $out/bin/pi-bolt \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          ripgrep
+          fd
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  # The executable is an AOT image: stripping or patching it damages it. Only
+  # the native modules are patched.
+  dontStrip = true;
+  dontPatchELF = true;
+  dontAutoPatchelf = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postFixup = lib.optionalString hostPlatform.isLinux ''
+    autoPatchelf $out/lib/pi-bolt/native
+  '';
+
+  passthru = {
+    inherit runtimeAssets;
+
+    withExtensions = exts: pi-bolt.override { extensions = exts; };
+
+    tests = {
+      # A `--version` string alone does not prove the AOT payload was loaded:
+      # the Bun runtime prints its own version too. Bun 1.5+ (the engine from
+      # RUNTIME_STAMP 50b837c76c76e482 on) has no static heap and reports the
+      # AOT image it mapped with BUN_AOT_VERBOSE=1 instead.
+      aot =
+        runCommand "${finalAttrs.pname}-aot-image-test"
+          {
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
+            meta.timeout = 60;
+          }
+          ''
+            output=$(HOME=$TMPDIR BUN_AOT_VERBOSE=1 pi-bolt --version 2>&1)
+            if ! grep -Eq '\[aot\] image: [0-9]+ bytes' <<< "$output"; then
+              echo "pi-bolt did not load its AOT image (Bun CLI fallback?):" >&2
+              echo "$output" >&2
+              exit 1
+            fi
+            touch $out
+          '';
+    };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Ahead-of-time compiled build of the pi coding agent, built from source";
+    homepage = "https://github.com/opensec-git/Pi-Bolt";
+    downloadPage = "https://github.com/opensec-git/Pi-Bolt/releases";
+    changelog = "https://github.com/opensec-git/Pi-Bolt/releases";
+    # Pi-Bolt and Bun are MIT; the bundled WebKit is LGPL-2.0-or-later and
+    # BSD-2-Clause per file (THIRD_PARTY_NOTICES.md).
+    license = with lib.licenses; [
+      mit
+      lgpl2Plus
+      bsd2
+    ];
+    sourceProvenance = [
+      lib.sourceTypes.fromSource
+      lib.sourceTypes.binaryNativeCode
+    ];
+    # Only x86_64-linux has been built. Upstream publishes aarch64 assets too,
+    # but the derivation is untested there; widen this once it has been built.
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.darrenmeehan ];
+    mainProgram = "pi-bolt";
+  };
+})
diff --git a/pkgs/by-name/pi/pi-bolt/update.sh b/pkgs/by-name/pi/pi-bolt/update.sh
new file mode 100755
index 000000000000..268bd590fd97
--- /dev/null
+++ b/pkgs/by-name/pi/pi-bolt/update.sh
@@ -0,0 +1,47 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl nix coreutils common-updater-scripts gnutar prefetch-npm-deps
+set -eu -o pipefail
+
+latestVersion=$(curl -sIL -o /dev/null -w '%{url_effective}' https://github.com/opensec-git/Pi-Bolt/releases/latest | sed 's#.*/pi-bolt-v##')
+currentVersion=$(nix eval --raw -f . pi-bolt.version)
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+  echo "package is up-to-date"
+  exit 0
+fi
+
+# Source: fetchFromGitHub, tag pi-bolt-vX.Y.Z (the tag follows version).
+sourceHash=$(nix-prefetch-url --unpack "https://github.com/opensec-git/Pi-Bolt/archive/refs/tags/pi-bolt-v${latestVersion}.tar.gz")
+sourceSri=$(nix-hash --to-sri --type sha256 "$sourceHash")
+update-source-version pi-bolt "$latestVersion" "$sourceSri" --ignore-same-version
+
+# npm deps tree for the new source (fetchNpmDeps; no import-from-derivation).
+lockdir=$(mktemp -d)
+curl -sL "https://github.com/opensec-git/Pi-Bolt/archive/refs/tags/pi-bolt-v${latestVersion}.tar.gz" |
+  tar xz -C "$lockdir" --strip-components=1 --wildcards '*/package-lock.json'
+npmDepsHash=$(prefetch-npm-deps "$lockdir/package-lock.json")
+sed -i -E "s|npmDepsHash = \"[^\"]+\"|npmDepsHash = \"$npmDepsHash\"|" pkgs/by-name/pi/pi-bolt/package.nix
+
+# Runtime assets: one fetchurl per platform.
+for platform in x86_64-linux aarch64-linux aarch64-darwin; do
+  case "$platform" in
+  x86_64-linux) asset=linux-x64 ;;
+  aarch64-linux) asset=linux-arm64 ;;
+  aarch64-darwin) asset=darwin-arm64 ;;
+  esac
+  url="https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v${latestVersion}/pi-bolt-runtime-${asset}.tar.gz"
+  source=$(nix-prefetch-url "$url" --name "pi-bolt-runtime-${asset}-${latestVersion}")
+  hash=$(nix-hash --to-sri --type sha256 "$source")
+  update-source-version pi-bolt "$latestVersion" "$hash" "$url" --system="$platform" --source-key="runtimeAssets.$platform" --ignore-same-version
+done
+
+# Engine stamp: a release file, not a Nix source.
+stamp=$(curl -fsSL "https://github.com/opensec-git/Pi-Bolt/releases/download/pi-bolt-v${latestVersion}/RUNTIME_STAMP")
+if [[ ! "$stamp" =~ ^[0-9a-f]{16}$ ]]; then
+  echo "unexpected RUNTIME_STAMP: $stamp" >&2
+  exit 1
+fi
+sed -i -E "s/runtimeStamp = \"[0-9a-f]{16}\"/runtimeStamp = \"$stamp\"/" pkgs/by-name/pi/pi-bolt/package.nix
