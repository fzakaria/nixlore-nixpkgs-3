From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] mesh-llmPlugins.blackboard: init at 0.1.4
Date: Thu, 05 Nov 2026 10:37:36 +0000
Message-ID: <583566.patch.2db4eb368dab@nixpkgs.nixlore.dev>
In-Reply-To: <583566@nixpkgs.nixlore.dev>
References: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566/commits/2db4eb368dab008e1f784c654839cc84d46153d0
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../mesh-llm/plugins/blackboard/package.nix   | 52 +++++++++++++++++++
 pkgs/by-name/me/mesh-llm/plugins/default.nix  |  1 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/blackboard/package.nix

diff --git a/pkgs/by-name/me/mesh-llm/plugins/blackboard/package.nix b/pkgs/by-name/me/mesh-llm/plugins/blackboard/package.nix
new file mode 100644
index 000000000000..38ba64393f38
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/blackboard/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  buildPackages,
+  pkg-config,
+  openssl,
+  nix-update-script,
+  mesh-llm,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mesh-llm-blackboard-plugin";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "Mesh-LLM";
+    repo = "blackboard-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gfQR2F8ehpPvhHOkozeArPiTB7NKGaJNkxll6sur5CU=";
+  };
+
+  cargoHash = "sha256-SWkgwxn/zgzGs9hHHBoYNndmyVGtc3WnjxC7bJm2a/E=";
+
+  __structuredAttrs = true;
+
+  # Otherwise mesh-llm-plugin's build script runs a prebuilt protoc.
+  env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
+
+  # reqwest's TLS uses OpenSSL except on macOS, which has its own.
+  nativeBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ];
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
+
+  passthru = {
+    # The name the plugin reports to the host, which must match its [[plugin]] entry.
+    pluginName = "blackboard";
+    updateScript = nix-update-script { };
+    tests.starts = mesh-llm.tests.plugins;
+  };
+
+  meta = {
+    description = "Blackboard collaboration plugin for MeshLLM";
+    homepage = "https://github.com/Mesh-LLM/blackboard-plugin";
+    changelog = "https://github.com/Mesh-LLM/blackboard-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "blackboard";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/me/mesh-llm/plugins/default.nix b/pkgs/by-name/me/mesh-llm/plugins/default.nix
index 1e530e08324c..04a8ea61a846 100644
--- a/pkgs/by-name/me/mesh-llm/plugins/default.nix
+++ b/pkgs/by-name/me/mesh-llm/plugins/default.nix
@@ -4,6 +4,7 @@
 }:
 
 lib.makeScope newScope (self: {
+  blackboard = self.callPackage ./blackboard/package.nix { };
   capsules = self.callPackage ./capsules/package.nix { };
   flash-moe = self.callPackage ./flash-moe/package.nix { };
   metrics = self.callPackage ./metrics/package.nix { };
