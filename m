From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] workmux: init at 0.1.184
Date: Fri, 04 Dec 2026 13:06:00 +0000
Message-ID: <597493.patch.a36232519611@nixpkgs.nixlore.dev>
In-Reply-To: <597493@nixpkgs.nixlore.dev>
References: <597493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597493/commits/a3623251961146a4b37e6148adb822909d57e400
X-GitHub-Login: 1Jo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204130600.CFBh4taTo2htthUaaqkMlXlzQW81NrzksvI37Cehn3s@z>

Giga-opinionated zero-friction workflow tool for managing git worktrees
and tmux windows as isolated development environments, useful for running
multiple AI agents in parallel without conflict.

Ported from numtide/llm-agents.nix.

Signed-off-by: Seong Yong-ju <sei40kr@gmail.com>
---
 pkgs/by-name/wo/workmux/package.nix | 71 +++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/wo/workmux/package.nix

diff --git a/pkgs/by-name/wo/workmux/package.nix b/pkgs/by-name/wo/workmux/package.nix
new file mode 100644
index 000000000000..dddef2c5208a
--- /dev/null
+++ b/pkgs/by-name/wo/workmux/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  gitMinimal,
+  installShellFiles,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "workmux";
+  version = "0.1.184";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "raine";
+    repo = "workmux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zrR1CNkAl9KiQp6B0cY/5kIh21zRDVVX67hSz3KtJCM=";
+  };
+
+  cargoHash = "sha256-2Q8ronyiU1ATwxMnWvr/rp7M09lphzHOUpvTyToVi/g=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  checkFlags = [
+    # Sandbox RPC and network proxy tests bind Unix/TCP sockets, which the
+    # Nix build sandbox on Darwin doesn't permit.
+    "--skip=sandbox::network_proxy::tests"
+    "--skip=sandbox::rpc::tests"
+  ];
+
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd workmux \
+        --bash <($out/bin/workmux completions bash) \
+        --fish <($out/bin/workmux completions fish) \
+        --zsh <($out/bin/workmux completions zsh)
+    ''
+    + ''
+      mkdir -p $out/share/workmux
+      cp -r skills $out/share/workmux/skills
+    '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  # workmux writes a log file under $HOME on startup; pass HOME (set by
+  # writableTmpDirAsHomeHook) through versionCheckHook's env-stripping subshell.
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Git worktrees + tmux windows for zero-friction parallel dev";
+    homepage = "https://github.com/raine/workmux";
+    changelog = "https://github.com/raine/workmux/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "workmux";
+    maintainers = with lib.maintainers; [ sei40kr ];
+    platforms = lib.platforms.unix;
+  };
+})
