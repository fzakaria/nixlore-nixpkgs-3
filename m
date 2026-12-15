From: "Channing He" <channinghey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komodo: add ui
Date: Tue, 15 Dec 2026 11:32:02 +0000
Message-ID: <602735.patch.549e8c6a3a16@nixpkgs.nixlore.dev>
In-Reply-To: <602735@nixpkgs.nixlore.dev>
References: <602735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602735/commits/549e8c6a3a164525f07a660862e5038ddd0d5c43
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ko/komodo/package.nix | 13 ++++-
 pkgs/by-name/ko/komodo/ui.nix      | 83 ++++++++++++++++++++++++++++++
 2 files changed, 95 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ko/komodo/ui.nix

diff --git a/pkgs/by-name/ko/komodo/package.nix b/pkgs/by-name/ko/komodo/package.nix
index 0b8c5afdbca6..d7474c49bd6d 100644
--- a/pkgs/by-name/ko/komodo/package.nix
+++ b/pkgs/by-name/ko/komodo/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   aws-lc,
   openssl,
+  callPackage,
   nix-update-script,
   nixosTests,
 }:
@@ -46,7 +47,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    ui = callPackage ./ui.nix { komodo = finalAttrs.finalPackage; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "ui"
+        "--subpackage"
+        "ui.clientNpmDeps"
+      ];
+    };
     tests = {
       inherit (nixosTests) komodo-periphery;
     };
@@ -67,6 +76,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       * Keep a record of all the actions that are performed and by whom.
 
       Komodo is composed of a single core and any amount of connected servers running the periphery application.
+
+      Core serves the web UI from `KOMODO_UI_PATH`: set it to the `komodo.ui` package.
     '';
     homepage = "https://komo.do";
     changelog = "https://github.com/moghtech/komodo/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/by-name/ko/komodo/ui.nix b/pkgs/by-name/ko/komodo/ui.nix
new file mode 100644
index 000000000000..a1720519e557
--- /dev/null
+++ b/pkgs/by-name/ko/komodo/ui.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenvNoCC,
+  buildPackages,
+  komodo,
+  nodejs_26,
+  npmHooks,
+  fetchNpmDeps,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "${komodo.pname}-ui";
+  inherit (komodo) version src;
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/ui";
+    hash = "sha256-RdUK+NxLTZQiHHIc57Gaew0Xd/WfXOOetDJtJzf3meM=";
+  };
+
+  # The UI links `komodo_client` from client/core/ts, which has its own lockfile.
+  clientNpmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-client-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/client/core/ts";
+    hash = "sha256-lLUVET8cxW8MRVLvRsUVHvIVAuiN7Z8fnAfLNkRVjKw=";
+  };
+
+  npmRoot = "ui";
+
+  nativeBuildInputs = [
+    nodejs_26
+    (npmHooks.override { nodejs = nodejs_26; }).npmConfigHook
+  ];
+
+  preConfigure = ''
+    npmRoot=client/core/ts npmDeps=$clientNpmDeps npmConfigHook
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    (cd client/core/ts && npm run build)
+
+    # sass-embedded ships a prebuilt Dart binary that cannot run in the sandbox.
+    substituteInPlace ui/node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail 'compilerCommand = (() => {' \
+        'compilerCommand = (() => { return ["${lib.getExe buildPackages.dart-sass}"];'
+
+    (cd ui && npm run build)
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    (cd ui && npm test)
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r ui/dist $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Web UI served by Komodo Core";
+    inherit (komodo.meta) homepage changelog maintainers;
+    license = lib.licenses.gpl3Plus;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
