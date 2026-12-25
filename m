From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] openshell-gateway: init at 0.1.15
Date: Fri, 25 Dec 2026 13:39:43 +0000
Message-ID: <607220.patch.403903229881@nixpkgs.nixlore.dev>
In-Reply-To: <607220@nixpkgs.nixlore.dev>
References: <607220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607220/commits/403903229881afbb73f3b843b922d7cf392699b7
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the gateway from the same release as the CLI to keep their
embedded image tags in sync. Disable anonymous telemetry.

Assisted-by: Antigravity (gemini-pro-orchestrator-neon)
---
 pkgs/by-name/op/openshell-gateway/package.nix | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/op/openshell-gateway/package.nix

diff --git a/pkgs/by-name/op/openshell-gateway/package.nix b/pkgs/by-name/op/openshell-gateway/package.nix
new file mode 100644
index 000000000000..86479e52cdf1
--- /dev/null
+++ b/pkgs/by-name/op/openshell-gateway/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  rustPlatform,
+  aws-lc,
+  openshell,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  cacert,
+  coreutils,
+  gitMinimal,
+  openssh,
+  pkg-config,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openshell-gateway";
+  # the gateway embeds the image tag, so it must match the CLI release
+  inherit (openshell) version src cargoHash;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+    openshell.z3
+  ];
+
+  nativeCheckInputs = [
+    cacert
+    gitMinimal
+    openssh
+    writableTmpDirAsHomeHook
+  ];
+
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+    # test fixtures exec tools at FHS paths absent from the build sandbox
+    substituteInPlace crates/openshell-gateway/tests/config_preflight.rs \
+      --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}'
+  '';
+
+  cargoBuildFlags = [
+    "--package"
+    "openshell-gateway"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  # every default feature except anonymous telemetry
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "defaults-without-telemetry" ];
+
+  env.OPENSHELL_IMAGE_TAG = finalAttrs.version;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    inherit (openshell.meta) homepage license maintainers;
+    changelog = "https://github.com/ai-openshell/openshell/releases/tag/v${finalAttrs.version}";
+    description = "Control plane that runs OpenShell sandboxes, built without telemetry";
+    mainProgram = "openshell-gateway";
+    platforms = lib.platforms.linux;
+  };
+})
