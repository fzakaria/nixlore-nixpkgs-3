From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gsd: replace with opengsd 1.24.3
Date: Sun, 01 Nov 2026 22:06:32 +0000
Message-ID: <581972.patch.e3fc0ace9dc5@nixpkgs.nixlore.dev>
In-Reply-To: <581972@nixpkgs.nixlore.dev>
References: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972/commits/e3fc0ace9dc5e89b20426dd2f407a36121542dd4
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101220632.ITIpouPdU5KeKSEZtzPmsx9jgQky-_CNwGuvdhP2SrE@z>

Follow the archived gsd-2 repository to OpenGSD Pi. Upstream restarted
release numbering at 1.0.0.

Build the pnpm workspace and compile the Rust engine from source. Declare
system libgit2 for the engine build and installed addon, as required by
the current Rust setup hook. Use the default Node.js runtime and headers
instead of Node.js 22. Repair workspace links and remove unused platform
binaries from the installation. Keep gsd as an alias to opengsd so existing
configurations use the replacement.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/gs/gsd/package.nix     |  83 ---------------
 pkgs/by-name/op/opengsd/package.nix | 157 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |   1 +
 3 files changed, 158 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/by-name/gs/gsd/package.nix
 create mode 100644 pkgs/by-name/op/opengsd/package.nix

diff --git a/pkgs/by-name/gs/gsd/package.nix b/pkgs/by-name/gs/gsd/package.nix
deleted file mode 100644
index 507db81baf98..000000000000
--- a/pkgs/by-name/gs/gsd/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  fetchNpmDeps,
-  nodejs_22,
-  makeWrapper,
-  fd,
-  ripgrep,
-  gh,
-}:
-
-buildNpmPackage (finalAttrs: {
-  pname = "gsd";
-  version = "3.0.0";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "gsd-build";
-    repo = "gsd-2";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-IXdsW7rUE6TIaIVqLSzVDwYZE+plvRwCXfepoMj/wQQ=";
-  };
-
-  npmDepsHash = "sha256-qOrMx2yBywxjavt7g5253mcWmYhTO6bbS6eecn04Kew=";
-
-  webNpmDeps = fetchNpmDeps {
-    name = "${finalAttrs.pname}-web-${finalAttrs.version}-npm-deps";
-    inherit (finalAttrs) src;
-    sourceRoot = "${finalAttrs.src.name}/web";
-    hash = "sha256-K6WndhLeST6jDgCetvUDeiJVkdPDzg6gz7pJjBqSi34=";
-  };
-
-  nodejs = nodejs_22;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
-
-  # buildNpmPackage's hooks read these as plain env vars; under
-  # __structuredAttrs they are bash variables that need to be exported.
-  prePatch = ''
-    export npmDeps webNpmDeps
-  '';
-
-  postPatch = ''
-    # The npm "files" array omits "extensions/" so workspace symlinks under
-    # node_modules/@gsd-extensions/* end up dangling after `npm pack`. Include
-    # the extensions sources so they ship with the package.
-    substituteInPlace package.json \
-      --replace-fail '"packages",' '"packages",
-        "extensions",'
-  '';
-
-  preBuild = ''
-    pushd web
-    makeCacheWritable=1 npmDeps="$webNpmDeps" npmConfigHook
-    popd
-  '';
-
-  postFixup =
-    let
-      binPath = lib.makeBinPath [
-        fd
-        ripgrep
-        gh
-      ];
-    in
-    ''
-      for bin in gsd gsd-cli; do
-        wrapProgram $out/bin/$bin --prefix PATH : ${binPath}
-      done
-    '';
-
-  meta = {
-    description = "Meta-prompting and spec-driven development system for autonomous coding agents";
-    homepage = "https://github.com/gsd-build/gsd-2";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ otavio ];
-    mainProgram = "gsd";
-  };
-})
diff --git a/pkgs/by-name/op/opengsd/package.nix b/pkgs/by-name/op/opengsd/package.nix
new file mode 100644
index 000000000000..4729855f34f5
--- /dev/null
+++ b/pkgs/by-name/op/opengsd/package.nix
@@ -0,0 +1,157 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpm_10,
+  pnpmConfigHook,
+  nodejs,
+  python3,
+  rustPlatform,
+  pkg-config,
+  libxcb,
+  libgit2,
+  alsa-lib,
+  makeWrapper,
+  autoPatchelfHook,
+  versionCheckHook,
+  fd,
+  ripgrep,
+  gh,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opengsd";
+  version = "1.24.3";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "open-gsd";
+    repo = "gsd-pi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6Bn2PlWlhUkmFISwPtXocV17kYLndDu27y3z8h3ZxiI=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 5;
+    pnpmInstallFlags = [ "--package-import-method=hardlink" ];
+    hash = "sha256-q9EgxbY81B2qJSXBX2bk2u4xhAeGzTQhLmsdgsw2LEs=";
+  };
+
+  nativeAddon = rustPlatform.buildRustPackage {
+    pname = "opengsd-engine";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/native";
+    cargoHash = "sha256-zj3o5RW95XMHFekCeQnluzrA0f0mu3MOdH61KiIzMHY=";
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ libgit2 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libxcb ];
+    doCheck = false;
+    installPhase = ''
+      runHook preInstall
+      install -Dm755 target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/libgsd_engine${stdenv.hostPlatform.extensions.sharedLibrary} \
+        $out/lib/gsd_engine.node
+      runHook postInstall
+    '';
+  };
+
+  nativeBuildInputs = [
+    pnpm_10
+    pnpmConfigHook
+    nodejs
+    python3
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = [
+    libgit2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libxcb
+    stdenv.cc.cc.lib
+    alsa-lib
+  ];
+
+  env = {
+    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
+    NEXT_TELEMETRY_DISABLED = "1";
+    npm_config_nodedir = nodejs;
+    npm_config_build_from_source = "true";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    node scripts/link-workspace-packages.cjs
+    pnpm rebuild node-pty
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    libdir=$out/lib/opengsd
+    mkdir -p $libdir $out/bin
+    cp -r dist packages extensions node_modules pkg src scripts integrations package.json $libdir/
+    mkdir -p $libdir/native/addon
+    cp ${finalAttrs.nativeAddon}/lib/gsd_engine.node \
+      $libdir/native/addon/gsd_engine.$(node -p 'process.platform + "-" + process.arch').node
+    find $libdir/node_modules/@earendil-works -type l -lname "$NIX_BUILD_TOP/*" -delete
+    node $libdir/scripts/link-workspace-packages.cjs
+
+    for bin in gsd gsd-cli; do
+      makeWrapper ${lib.getExe nodejs} $out/bin/$bin \
+        --add-flags "$libdir/dist/bootstrap.js" \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            fd
+            ripgrep
+            gh
+          ]
+        }
+    done
+    makeWrapper ${lib.getExe nodejs} $out/bin/gsd-mcp-server \
+      --add-flags "$libdir/packages/mcp-server/bin/gsd-mcp-server.js"
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    # Use the source-built engine and discard binaries for other platforms.
+    find $out/lib/opengsd -type d \
+      \( -name '*linux*musl*' -o -path '*/@opengsd/engine-*' \) \
+      -prune -exec rm -rf {} +
+    koffiPlatform=$(node -p 'process.platform + "_" + process.arch')
+    while IFS= read -r koffiDir; do
+      find "$koffiDir" -mindepth 1 -maxdepth 1 ! -name "$koffiPlatform" \
+        -exec rm -rf {} +
+    done < <(find $out/lib/opengsd -type d -path '*/koffi/build/koffi')
+    find $out -xtype l -delete
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  postInstallCheck = ''
+    node - <<EOF
+    const assert = require('node:assert/strict');
+    const native = require('$out/lib/opengsd/packages/native/dist/index.js');
+    assert(native.isNativeAddonLoaded(), 'OpenGSD native addon failed to load');
+    assert.equal(native.visibleWidth('hello'), 5);
+    EOF
+  '';
+
+  meta = {
+    description = "Local-first coding agent for planning, implementing, and verifying project work";
+    homepage = "https://github.com/open-gsd/gsd-pi";
+    changelog = "https://github.com/open-gsd/gsd-pi/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ otavio ];
+    mainProgram = "gsd";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f752e762af7e..bbf28a3921dc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1255,6 +1255,7 @@ mapAliases {
   gruvbox-material-gtk-theme = throw "'gruvbox-material-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   gscan2pdf = throw "'gscan2pdf' has been removed, as it was superseded upstream by its rewrite 'scantpaper'"; # Added 2026-11-20
   gscrabble = throw "'gscrabble' has been removed, as it is unmaintained upstream, and broken in nixpkgs"; # Added 2026-01-03
+  gsd = opengsd; # Added 2026-11-01
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
   gshogi = throw "'gshogi' has been removed as it is no longer developed upstream."; # Added 2026-09-04
   gssdp = throw "'gssdp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using `gssdp_1_6` instead"; # Added 2026-06-07
