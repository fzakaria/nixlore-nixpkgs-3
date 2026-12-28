From: "s-shiraki" <s.shiraki.business@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kueuectl: init at 0.21.2
Date: Mon, 28 Dec 2026 15:15:01 +0000
Message-ID: <608532.patch.20d328234254@nixpkgs.nixlore.dev>
In-Reply-To: <608532@nixpkgs.nixlore.dev>
References: <608532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608532/commits/20d328234254c431d030fe13f3f4e337ac947aa2
X-GitHub-Login: highpon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kueuectl/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ku/kueuectl/package.nix

diff --git a/pkgs/by-name/ku/kueuectl/package.nix b/pkgs/by-name/ku/kueuectl/package.nix
new file mode 100644
index 000000000000..1a471bb44c4a
--- /dev/null
+++ b/pkgs/by-name/ku/kueuectl/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kueuectl";
+  version = "0.21.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kubernetes-sigs";
+    repo = "kueue";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KWN7wbCuqEApzJwwoOw645BE4XQmsbVfxXa6i686HGs=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd/kueuectl" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=sigs.k8s.io/kueue/pkg/version.GitVersion=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    ln -s $out/bin/kueuectl $out/bin/kubectl-kueue
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd kueuectl \
+      --bash <($out/bin/kueuectl completion bash) \
+      --fish <($out/bin/kueuectl completion fish) \
+      --zsh <($out/bin/kueuectl completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for Kueue, a Kubernetes-native job queueing system";
+    homepage = "https://kueue.sigs.k8s.io/docs/reference/kubectl-kueue/";
+    changelog = "https://github.com/kubernetes-sigs/kueue/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ highpon ];
+    mainProgram = "kueuectl";
+  };
+})
