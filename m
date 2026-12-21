From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stencila: init at 2.19.0
Date: Mon, 21 Dec 2026 15:14:23 +0000
Message-ID: <605578.patch.7145e497817d@nixpkgs.nixlore.dev>
In-Reply-To: <605578@nixpkgs.nixlore.dev>
References: <605578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605578/commits/7145e497817dd16f661cf5b4a0dc012235132f40
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: `DeepSeek V4.1 Flash 1214`
Co-authored-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/st/stencila/package.nix | 144 +++++++++++++++++++++++++++
 1 file changed, 144 insertions(+)
 create mode 100644 pkgs/by-name/st/stencila/package.nix

diff --git a/pkgs/by-name/st/stencila/package.nix b/pkgs/by-name/st/stencila/package.nix
new file mode 100644
index 000000000000..6189658a4de3
--- /dev/null
+++ b/pkgs/by-name/st/stencila/package.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  buildNpmPackage,
+  nodejs_26,
+  versionCheckHook,
+  nix-update-script,
+  runCommand,
+
+  # build-time
+  cmake,
+  mold,
+  pkg-config,
+  rustfmt,
+
+  # run-time
+  dbus,
+  oniguruma,
+  openssl,
+  sqlite,
+  zstd,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stencila";
+  version = "2.19.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "stencila";
+    repo = "stencila";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/q9bwnMIuaPZJNSGHnFEsIJ+SPn25Y3GH/E2bVZNfxw=";
+  };
+
+  cargoHash = "sha256-gL5JwcUWRqtxCHlk+vocq39qdb6QKUFS8DfylJ8tqDo=";
+  cargoBuildFlags = [
+    "--package=stencila-cli"
+    "--bin=stencila"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    rustfmt # required by headless_chrome's build script
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ mold ];
+
+  buildInputs = [
+    dbus
+    oniguruma
+    openssl
+    sqlite
+    zstd
+  ];
+
+  preBuild = ''
+    mkdir -p web
+    ln -s ${finalAttrs.passthru.webDist} web/dist
+  '';
+
+  # requires language kernels, uv and network access
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--subpackage=webDist" ];
+    };
+
+    webDist = buildNpmPackage {
+      pname = "stencila-web-dist";
+
+      inherit (finalAttrs)
+        version
+        src
+        ;
+
+      nodejs = nodejs_26;
+
+      npmDepsFetcherVersion = 2;
+      npmDepsHash = "sha256-YQEoEvtHw9WfD5WnNAH0YEBSmuCelvK3yqxR2ExhWUE=";
+
+      dontNpmBuild = true;
+      dontNpmInstall = true;
+
+      buildPhase = ''
+        runHook preBuild
+        npm run build --workspace=@stencila/types
+        npm run build --workspace=@stencila/web
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        cp -r web/dist $out
+        runHook postInstall
+      '';
+    };
+
+    tests.basic =
+      runCommand "${finalAttrs.pname}-test"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          cat > demo.smd <<'EOF'
+          # Smoke test
+
+          ```js exec
+          const x = 6 * 7;
+          x
+          ```
+
+          Result: `x`{js exec}.
+          EOF
+
+          stencila render demo.smd out.html --yes
+          grep -q 'stencila-integer>42</stencila-integer>' out.html
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "CLI tool to create and publish data-driven documents";
+    homepage = "https://stencila.io";
+    changelog = "https://github.com/stencila/stencila/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    mainProgram = "stencila";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+    license = # see upstream's REUSE.toml for detailed info
+      with lib.licenses;
+      (AND [
+        asl20
+        mit # icons and themes
+      ]);
+  };
+})
