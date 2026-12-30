From: "ScribblerCoder" <silvercryptor@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cozypkg: init at 1.8.1
Date: Wed, 30 Dec 2026 15:33:55 +0000
Message-ID: <609477.patch.d3fba23e59e1@nixpkgs.nixlore.dev>
In-Reply-To: <609477@nixpkgs.nixlore.dev>
References: <609477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609477/commits/d3fba23e59e1872fcfa6047b9bb1fa3757f39c58
X-GitHub-Login: ScribblerCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230153355.PUVAliggANK3qQPzvdJ1W-7ZJzBmctE8DSNFNeZPULc@z>

Assisted-by: Cursor
---
 pkgs/by-name/co/cozypkg/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/co/cozypkg/package.nix

diff --git a/pkgs/by-name/co/cozypkg/package.nix b/pkgs/by-name/co/cozypkg/package.nix
new file mode 100644
index 000000000000..e3d532f8cbaf
--- /dev/null
+++ b/pkgs/by-name/co/cozypkg/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cozypkg";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    owner = "cozystack";
+    repo = "cozystack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k0c68ierW2BGUvWGVW58K2r6UiWiEQzppSyvjp6TsRo=";
+  };
+
+  vendorHash = "sha256-fd0AS/gxcqRJnnEFdfI9Itq3Jp5cqdK+VwD8cYDAaPA=";
+
+  subPackages = [ "cmd/cozypkg" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/cozystack/cozystack/cmd/cozypkg/cmd.Version=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Unit tests create throwaway git repos and expect a writable HOME.
+  nativeCheckInputs = [
+    git
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd cozypkg \
+      --bash <($out/bin/cozypkg completion bash) \
+      --fish <($out/bin/cozypkg completion fish) \
+      --zsh <($out/bin/cozypkg completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for authoring, publishing, and managing Cozystack marketplace packages";
+    homepage = "https://github.com/cozystack/cozystack";
+    changelog = "https://github.com/cozystack/cozystack/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ScribblerCoder ];
+    mainProgram = "cozypkg";
+    platforms = lib.platforms.unix;
+  };
+})
