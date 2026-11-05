From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] mesh-llmPlugins.openai-endpoint: init at 0.3.1
Date: Thu, 05 Nov 2026 10:37:30 +0000
Message-ID: <583566.patch.40560e9d76fc@nixpkgs.nixlore.dev>
In-Reply-To: <583566@nixpkgs.nixlore.dev>
References: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566/commits/40560e9d76fc818c9a7f2d80e96bdad05ddd834e
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm/plugins/default.nix  |  8 ++++
 .../plugins/openai-endpoint/package.nix       | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/default.nix
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix

diff --git a/pkgs/by-name/me/mesh-llm/plugins/default.nix b/pkgs/by-name/me/mesh-llm/plugins/default.nix
new file mode 100644
index 000000000000..5f7db0f32779
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/default.nix
@@ -0,0 +1,8 @@
+{
+  lib,
+  newScope,
+}:
+
+lib.makeScope newScope (self: {
+  openai-endpoint = self.callPackage ./openai-endpoint/package.nix { };
+})
diff --git a/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix b/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix
new file mode 100644
index 000000000000..dfc03a2c3e28
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  buildPackages,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mesh-llm-openai-endpoint-plugin";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Mesh-LLM";
+    repo = "openai-endpoint-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gPeMvX6VyapdGu+QhzgRIIkOdcbQ40vCaWd9NqDvQCE=";
+  };
+
+  cargoHash = "sha256-ZLKTLn1mPqNP9WN2ylw18baXjSzPO5bW7h889bSBC+o=";
+
+  __structuredAttrs = true;
+
+  env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
+
+  # Only the tests' HTTP client (reqwest) needs OpenSSL; macOS uses its own TLS.
+  nativeCheckInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ];
+  checkInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
+
+  passthru = {
+    # The name the plugin reports to the host, which must match its [[plugin]] entry.
+    pluginName = "openai-endpoint";
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Attach an OpenAI-compatible server to a MeshLLM mesh";
+    homepage = "https://github.com/Mesh-LLM/openai-endpoint-plugin";
+    changelog = "https://github.com/Mesh-LLM/openai-endpoint-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "openai-endpoint";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98b7cc9dcdcc..880d737bb86a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7156,6 +7156,8 @@ with pkgs;
       inherit modules;
     };
 
+  mesh-llmPlugins = recurseIntoAttrs (callPackage ../by-name/me/mesh-llm/plugins { });
+
   nushellPlugins = recurseIntoAttrs (callPackage ../by-name/nu/nushell/plugins { });
 
   net-tools =
