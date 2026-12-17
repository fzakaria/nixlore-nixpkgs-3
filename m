From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opentodo-cli: init at 1.22.2
Date: Thu, 17 Dec 2026 00:44:33 +0000
Message-ID: <603465.patch.1b9bb7f42e49@nixpkgs.nixlore.dev>
In-Reply-To: <603465@nixpkgs.nixlore.dev>
References: <603465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603465/commits/1b9bb7f42e49db97a586e90cbd97721f58102886
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217004433.59YwobUhw9ga-mjxlZccBXIHLk2y5y80swh-xe90NYc@z>

Assisted-by: Pi (Opus 5.5)
---
 pkgs/by-name/op/opentodo-cli/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/op/opentodo-cli/package.nix

diff --git a/pkgs/by-name/op/opentodo-cli/package.nix b/pkgs/by-name/op/opentodo-cli/package.nix
new file mode 100644
index 000000000000..122ca43bd2dd
--- /dev/null
+++ b/pkgs/by-name/op/opentodo-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  installShellFiles,
+  opentodo,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "opentodo-cli";
+  inherit (opentodo) version src vendorHash;
+
+  __structuredAttrs = true;
+
+  subPackages = [ "cmd/ot" ];
+
+  # Static, as upstream builds it.
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ot \
+      --bash <($out/bin/ot completion bash) \
+      --fish <($out/bin/ot completion fish) \
+      --zsh <($out/bin/ot completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Command-line client for OpenTodo";
+    homepage = "https://open-todo.app";
+    changelog = "https://github.com/OpenTodoApp/OpenTodo/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ shrub24 ];
+    mainProgram = "ot";
+  };
+})
