From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rscue: init at 0.18.0
Date: Sun, 20 Dec 2026 17:10:12 +0000
Message-ID: <605126.patch.61bc7b8e0119@nixpkgs.nixlore.dev>
In-Reply-To: <605126@nixpkgs.nixlore.dev>
References: <605126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605126/commits/61bc7b8e0119a3f1b5cac9e1b5cb1e5d62ea95d4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rscue/package.nix | 84 +++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/rs/rscue/package.nix

diff --git a/pkgs/by-name/rs/rscue/package.nix b/pkgs/by-name/rs/rscue/package.nix
new file mode 100644
index 000000000000..572ca2cd13e9
--- /dev/null
+++ b/pkgs/by-name/rs/rscue/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  rustPackages_1_100,
+  fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  gitMinimal,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rscue";
+  version = "0.18.0";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "cuenv";
+    repo = "cuenv";
+    tag = "rscue/${finalAttrs.version}";
+    hash = "sha256-Sukt6l76DK3nUGjeo15qCzWXA9slyt1jc95K2Yx8boI=";
+  };
+
+  cargoHash = "sha256-Ey3SW096mK4O2qlogGYkyC+ko+0J/eRX84mzgZoxIoM=";
+
+  cargoBuildFlags = [
+    "-p"
+    "rscue-cli"
+  ];
+
+  cargoTestFlags = [
+    "--package=rscue-cli"
+    "--package=rscue-core"
+    "--package=rscue-evaluator"
+    "--package=rscue-export"
+    "--package=rscue-hir"
+    "--package=rscue-loader"
+    "--package=rscue-parser"
+    "--package=rscue-stdlib"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  # Isolates each test in its own process to avoid ETXTBSY races when parallel
+  # tests write and execute temporary shell scripts.
+  useNextest = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=rscue/(.*)" ];
+  };
+
+  meta = {
+    description = "Fast, standalone Rust implementation of the CUE configuration language evaluator, validator, exporter, and CLI";
+    homepage = "https://github.com/cuenv/cuenv/tree/main/crates/rscue";
+    changelog = "https://github.com/cuenv/cuenv/releases/tag/rscue/${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [
+      rawkode
+    ];
+    mainProgram = "rscue";
+  };
+})
