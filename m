From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weavon: init at 0.3.3
Date: Mon, 14 Dec 2026 02:43:54 +0000
Message-ID: <602159.patch.1654595581a0@nixpkgs.nixlore.dev>
In-Reply-To: <602159@nixpkgs.nixlore.dev>
References: <602159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602159/commits/1654595581a0604ae0bd8c5cec99e5d2c63ae895
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/we/weavon/package.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/we/weavon/package.nix

diff --git a/pkgs/by-name/we/weavon/package.nix b/pkgs/by-name/we/weavon/package.nix
new file mode 100644
index 000000000000..c2d1c38a1017
--- /dev/null
+++ b/pkgs/by-name/we/weavon/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "weavon";
+  version = "0.3.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "weavon";
+    repo = "weavon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PUo+p8K6BqSV4W7Rdl/eRL4/1XBYOJwf0wO73bFUQBg=";
+  };
+
+  cargoHash = "sha256-w8GJRqHFuGQPOpV+pZjjUdafR+NJvXwsTqkDBpMK/2o=";
+
+  cargoBuildFlags = [
+    "--package"
+    "weavon-cli"
+  ];
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [
+    "--lib"
+    "--bins"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd weavon \
+      --bash <($out/bin/weavon completions bash) \
+      --fish <($out/bin/weavon completions fish) \
+      --zsh <($out/bin/weavon completions zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pandoc-compatible document converter written in Rust";
+    longDescription = ''
+      Weavon is a fast, single-binary document converter and publishing tool written in Rust.
+      It turns Markdown, Word, HTML, LaTeX, PDF, and dozens of other formats into each other,
+      and it works as a drop-in replacement for Pandoc.
+    '';
+    homepage = "https://weavon.org";
+    changelog = "https://github.com/weavon/weavon/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ haansn08 ];
+    mainProgram = "weavon";
+  };
+})
