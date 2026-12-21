From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dollarlint: init at 0.1.29
Date: Mon, 21 Dec 2026 21:52:28 +0000
Message-ID: <605732.patch.fa6d3c0fec85@nixpkgs.nixlore.dev>
In-Reply-To: <605732@nixpkgs.nixlore.dev>
References: <605732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605732/commits/fa6d3c0fec8550a0b33ba793801c587759db36a8
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dollarlint/dollarlint

Assisted-by: nix-init
---
 pkgs/by-name/do/dollarlint/package.nix | 74 ++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/do/dollarlint/package.nix

diff --git a/pkgs/by-name/do/dollarlint/package.nix b/pkgs/by-name/do/dollarlint/package.nix
new file mode 100644
index 000000000000..adf4d07b6edc
--- /dev/null
+++ b/pkgs/by-name/do/dollarlint/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dollarlint";
+  version = "0.1.29";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dollarlint";
+    repo = "dollarlint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tpCYZB500ErWqANlRIDqSo+ShR5tIdNeS2McF+If6Go=";
+  };
+
+  vendorHash = "sha256-NFg4qkr0/jrwotK+QAj1Zr2onYZDMqcENvg47GCL4jc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/dollarlint/dollarlint/internal/cli.version=${finalAttrs.version}"
+  ];
+
+  checkFlags =
+    let
+      testsToIgnore = [
+        # Test hardcoded to assert that the version variable equals it's default value "dev"
+        # https://github.com/dollarlint/dollarlint/blob/f99f37779a6663ae3ff820f5d2e026814803cbc3/internal/cli/cli_test.go#L715
+        "TestHelpAndVersionCommands"
+        # Issues HTTP request to https://json-schema.org/draft/2020-12/schema
+        "TestLintEndToEndWithIgnoresAndAssociations"
+        "TestSourceMapJSONPositions"
+        "TestLintBranchErrorsOutputMode"
+
+      ];
+      testsToIgnorePattern = "^(${builtins.concatStringsSep "|" testsToIgnore})$";
+    in
+    [
+      "-skip=${testsToIgnorePattern}"
+    ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dollarlint \
+        --bash <("$out/bin/dollarlint" completion bash) \
+        --fish <("$out/bin/dollarlint" completion fish) \
+        --zsh <("$out/bin/dollarlint" completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Schema validation for every JSON, YAML, & TOML file you've got";
+    homepage = "https://dollarlint.dev/";
+    downloadPage = "https://github.com/dollarlint/dollarlint";
+    changelog = "https://github.com/dollarlint/dollarlint/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "dollarlint";
+  };
+})
