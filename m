From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] rea: package native npm dependencies
Date: Sat, 12 Dec 2026 20:05:22 +0000
Message-ID: <601512.patch.49577b280151@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/49577b280151ba36e5a923c834166de0c8f267d5
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212200522.WgOqQys65aneqqr466gux92nal217ZczOvquCt3wvuM@z>

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/node-pty.nix | 71 ++++++++++++++++++++++++++++++++
 pkgs/by-name/re/rea/package.nix  | 59 ++++++++++++++++++++++++--
 2 files changed, 127 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/re/rea/node-pty.nix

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
index c035aa891e2e..3d7827e76ee9 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildNpmPackage,
+  callPackage,
   fetchFromGitHub,
   nix-update-script,
   nodejs,
@@ -11,6 +12,16 @@
 let
   inherit (stdenv) buildPlatform hostPlatform;
 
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
   canExecute = buildPlatform.canExecute hostPlatform;
 in
 buildNpmPackage (finalAttrs: {
@@ -29,6 +40,8 @@ buildNpmPackage (finalAttrs: {
   inherit nodejs;
   npmDepsHash = "sha256-XxeR0aO5B4ADtqOnBKIIGjxDKYliR6fbGDpkKAUGqTs=";
 
+  # Frida's install script downloads a native binding. Preserve the locked
+  # platform dependencies used by PTY capture and XZ decoding.
   npmFlags = [ "--ignore-scripts" ];
 
   # Rolldown runs on the build platform. Select host binaries when pruning
@@ -47,10 +60,45 @@ buildNpmPackage (finalAttrs: {
     npm run artifacts:skills
   '';
 
-  postInstall = lib.optionalString (buildPlatform != hostPlatform) ''
+  postInstall = ''
+    packageRoot="$out/lib/node_modules/rea-agents"
+
+    rm -rf "$packageRoot/node_modules/frida"
+  ''
+  + lib.optionalString (buildPlatform != hostPlatform) ''
     # The npm setup hook patches dependency scripts to use the build-time Node.
-    patchShebangs --host --update "$out/lib/node_modules/rea-agents/node_modules"
-  '';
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
+  );
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
@@ -70,5 +118,10 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ johnrtitor ];
     mainProgram = "rea";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # EVMole and other locked WASM assets.
+      binaryNativeCode # The locked @napi-rs/lzma platform binding.
+    ];
   };
 })
