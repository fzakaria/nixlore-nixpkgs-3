From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openshell-driver-podman: init at 0.1.15
Date: Fri, 25 Dec 2026 13:39:45 +0000
Message-ID: <607220.patch.22ee9b14e16a@nixpkgs.nixlore.dev>
In-Reply-To: <607220@nixpkgs.nixlore.dev>
References: <607220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607220/commits/22ee9b14e16a4f80e0e8bf9c01bbf5d46c47d673
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the matching release tag from ai-openshell/desktop. Verified
that Cargo.lock pins the same OpenShell commit as the gateway.

Evaluated on x86_64-linux and aarch64-linux.

Assisted-by: Antigravity (gemini-pro-orchestrator-neon)
---
 .../op/openshell-driver-podman/package.nix    | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/op/openshell-driver-podman/package.nix

diff --git a/pkgs/by-name/op/openshell-driver-podman/package.nix b/pkgs/by-name/op/openshell-driver-podman/package.nix
new file mode 100644
index 000000000000..cf045c9aab85
--- /dev/null
+++ b/pkgs/by-name/op/openshell-driver-podman/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  aws-lc,
+  openshell,
+  versionCheckHook,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openshell-driver-podman";
+  inherit (openshell) version;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ai-openshell";
+    repo = "desktop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pRPqkd2G21etOanedeWk0xOyfe3rgVVdsDTx6zluqQY=";
+  };
+
+  cargoHash = "sha256-9vMLUJ37L/qR+bog0vkARw9wac5cOnfSNFCKLQrFDlM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [ aws-lc ];
+
+  postPatch = ''
+    # build scripts of the vendored openshell crates read ../../proto
+    cp -r ${openshell.src}/proto "$cargoDepsCopy/proto"
+  '';
+
+  cargoBuildFlags = [
+    "--package"
+    "openshell-driver-podman"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  env = {
+    # read by the vendored openshell-core at compile time
+    OPENSHELL_GIT_VERSION = finalAttrs.version;
+    OPENSHELL_IMAGE_TAG = finalAttrs.version;
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    inherit (openshell.meta) license maintainers;
+    description = "Podman compute driver launched by the OpenShell gateway";
+    homepage = "https://github.com/ai-openshell/desktop";
+    mainProgram = "openshell-driver-podman";
+    platforms = lib.platforms.linux;
+  };
+})
