From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] mesh-llmPlugins.agents: init at 0.1.1
Date: Thu, 05 Nov 2026 10:37:37 +0000
Message-ID: <583566.patch.9400a729339d@nixpkgs.nixlore.dev>
In-Reply-To: <583566@nixpkgs.nixlore.dev>
References: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566/commits/9400a729339df290016de216fe7758b09f569cd7
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../me/mesh-llm/plugins/agents/package.nix    | 50 +++++++++++++++++++
 pkgs/by-name/me/mesh-llm/plugins/default.nix  |  1 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/agents/package.nix

diff --git a/pkgs/by-name/me/mesh-llm/plugins/agents/package.nix b/pkgs/by-name/me/mesh-llm/plugins/agents/package.nix
new file mode 100644
index 000000000000..826a798358f1
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/agents/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  buildPackages,
+  pkg-config,
+  sqlite,
+  nix-update-script,
+  mesh-llm,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mesh-llm-agents-plugin";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Mesh-LLM";
+    repo = "agents-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hwhNXrYGbgw9o0FA+VdN+qUBc/dBqU7F53I6MNcFNPg=";
+  };
+
+  cargoHash = "sha256-c5g8/larS/V9FM96kJ5xEwAriFGLaQTdlAoTFPEIeKE=";
+
+  __structuredAttrs = true;
+
+  # Otherwise mesh-llm-plugin's build script runs a prebuilt protoc.
+  env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
+
+  # rusqlite's libsqlite3-sys finds SQLite through pkg-config.
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ sqlite ];
+
+  passthru = {
+    # The name the plugin reports to the host, which must match its [[plugin]] entry.
+    pluginName = "agents";
+    updateScript = nix-update-script { };
+    tests.starts = mesh-llm.tests.plugins;
+  };
+
+  meta = {
+    description = "Mesh-native A2A agents and MCP tooling plugin for MeshLLM";
+    homepage = "https://github.com/Mesh-LLM/agents-plugin";
+    changelog = "https://github.com/Mesh-LLM/agents-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "agents";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/me/mesh-llm/plugins/default.nix b/pkgs/by-name/me/mesh-llm/plugins/default.nix
index 04a8ea61a846..585caaaa129e 100644
--- a/pkgs/by-name/me/mesh-llm/plugins/default.nix
+++ b/pkgs/by-name/me/mesh-llm/plugins/default.nix
@@ -4,6 +4,7 @@
 }:
 
 lib.makeScope newScope (self: {
+  agents = self.callPackage ./agents/package.nix { };
   blackboard = self.callPackage ./blackboard/package.nix { };
   capsules = self.callPackage ./capsules/package.nix { };
   flash-moe = self.callPackage ./flash-moe/package.nix { };
