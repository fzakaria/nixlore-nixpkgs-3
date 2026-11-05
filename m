From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] mesh-llmPlugins.capsules: init at 0.1.26
Date: Thu, 05 Nov 2026 10:37:31 +0000
Message-ID: <583566.patch.08a0b3e04ba8@nixpkgs.nixlore.dev>
In-Reply-To: <583566@nixpkgs.nixlore.dev>
References: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566/commits/08a0b3e04ba810614f0eb1e56e2169c380ee62b8
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 .../me/mesh-llm/plugins/capsules/package.nix  | 83 +++++++++++++++++++
 pkgs/by-name/me/mesh-llm/plugins/default.nix  |  1 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/capsules/package.nix

diff --git a/pkgs/by-name/me/mesh-llm/plugins/capsules/package.nix b/pkgs/by-name/me/mesh-llm/plugins/capsules/package.nix
new file mode 100644
index 000000000000..f5710b249da2
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/capsules/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  buildPackages,
+  pkg-config,
+  sqlite,
+  nix-update-script,
+}:
+
+let
+  # capsule-engine embeds files from the Go tree of its repository, which
+  # Cargo has for a git dependency but the vendored crate lacks. The same
+  # revision as in Cargo.lock.
+  capsuleEngineSrc = fetchFromGitHub {
+    owner = "action-state-group";
+    repo = "capsule-engine";
+    rev = "b84d7d0f2d48f9acdf79880dc1e3fa059aba1355";
+    hash = "sha256-lfb5Y2Q+jcyNI9z+I4goGZa0x6lI+cvBIV8gPEIleBY=";
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mesh-llm-capsules-plugin";
+  version = "0.1.26";
+
+  src = fetchFromGitHub {
+    owner = "Mesh-LLM";
+    repo = "capsules-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XS8gnby+Gh+6SB3vnGZxTDoQGBsuWE0rTDF3Bo3OmgI=";
+  };
+
+  cargoRoot = "crates/evidence-plugin";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-UWmVfFkeRNMFwDMsCJvwfgBOomllvooWgihM0JhL38k=";
+
+  __structuredAttrs = true;
+
+  # The mesh-llm-plugin this release pins runs a prebuilt protoc even when
+  # PROTOC is set (mesh-llm-plugin uses PROTOC since Mesh-LLM/mesh-llm#2448).
+  # Drop with the capsules release after 0.1.26, which has https://github.com/Mesh-LLM/capsules-plugin/pull/310.
+  postPatch = ''
+    substituteInPlace "$cargoDepsCopy"/*/mesh-llm-plugin-*/build.rs \
+      --replace-fail 'unsafe { std::env::set_var("PROTOC", protoc) };' \
+                     'if std::env::var_os("PROTOC").is_none() { unsafe { std::env::set_var("PROTOC", protoc) }; }'
+    # capsule-engine's Go tree, see capsuleEngineSrc.
+    grep -qF '${capsuleEngineSrc.rev}' ${finalAttrs.cargoRoot}/Cargo.lock \
+      || { echo "capsuleEngineSrc.rev is not the capsule-engine in Cargo.lock" >&2; exit 1; }
+    engine=$(echo "$cargoDepsCopy"/*/capsule-engine-*)
+    cp -r ${capsuleEngineSrc}/go "$engine/../../go"
+  '';
+
+  env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
+
+  # rusqlite's libsqlite3-sys finds SQLite through pkg-config.
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ sqlite ];
+
+  # Some tests start servers on 127.0.0.1.
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Compares with Apple's codesign, which the build environment doesn't have.
+    "--skip=producer::runtime_attest::tests::measure_self_produces_real_os_measured_matching_codesign_ground_truth"
+  ];
+
+  passthru = {
+    # The name the plugin reports to the host, which must match its [[plugin]] entry.
+    pluginName = "capsules";
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Signed, hash-chained exchange audit logs for MeshLLM";
+    homepage = "https://github.com/Mesh-LLM/capsules-plugin";
+    changelog = "https://github.com/Mesh-LLM/capsules-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "capsules";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/me/mesh-llm/plugins/default.nix b/pkgs/by-name/me/mesh-llm/plugins/default.nix
index 5f7db0f32779..df54eaeefee3 100644
--- a/pkgs/by-name/me/mesh-llm/plugins/default.nix
+++ b/pkgs/by-name/me/mesh-llm/plugins/default.nix
@@ -4,5 +4,6 @@
 }:
 
 lib.makeScope newScope (self: {
+  capsules = self.callPackage ./capsules/package.nix { };
   openai-endpoint = self.callPackage ./openai-endpoint/package.nix { };
 })
