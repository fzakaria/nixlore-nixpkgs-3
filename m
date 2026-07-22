From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todo-tree: init at 5.0.0
Date: Wed, 22 Jul 2026 11:21:26 +0000
Message-ID: <544510.patch.9a43a94380b8@nixpkgs.nixlore.dev>
In-Reply-To: <544510@nixpkgs.nixlore.dev>
References: <544510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544510/commits/9a43a94380b83f0a4db05c67edd8607948ad2aa7
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/atrtde/todo-tree

Assisted-by: nix-init
---
 pkgs/by-name/to/todo-tree/package.nix | 56 +++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/to/todo-tree/package.nix

diff --git a/pkgs/by-name/to/todo-tree/package.nix b/pkgs/by-name/to/todo-tree/package.nix
new file mode 100644
index 000000000000..95823ba6063d
--- /dev/null
+++ b/pkgs/by-name/to/todo-tree/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "todo-tree";
+  version = "5.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "atrtde";
+    repo = "todo-tree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aLWgwLYpFaWbXN479XDMutscXWlf6nNJOzXMl/7RSpo=";
+  };
+
+  cargoHash = "sha256-mb2OgSQrGGD5phybbKkBJabHSsdfldk2hekAJiDRuq8=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installManPage --name todo-tree.1 <($out/bin/todo-tree man)
+
+    installShellCompletion --cmd todo-tree \
+      --bash <($out/bin/todo-tree completions bash) \
+      --fish <($out/bin/todo-tree completions fish) \
+      --zsh <($out/bin/todo-tree completions zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool to find and display TODO-style comments in your codebase";
+    homepage = "https://github.com/atrtde/todo-tree";
+    changelog = "https://github.com/atrtde/todo-tree/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "todo-tree";
+  };
+})
