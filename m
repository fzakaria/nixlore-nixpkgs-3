From: "Daniel Drack" <daniel.drack@fullstacks.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ysort: init at 1.2.7
Date: Tue, 15 Dec 2026 07:31:48 +0000
Message-ID: <602665.patch.3fbcf2dd5d45@nixpkgs.nixlore.dev>
In-Reply-To: <602665@nixpkgs.nixlore.dev>
References: <602665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602665/commits/3fbcf2dd5d450469174894a64c748531641e2301
X-GitHub-Login: DrackThor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ys/ysort/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ys/ysort/package.nix

diff --git a/pkgs/by-name/ys/ysort/package.nix b/pkgs/by-name/ys/ysort/package.nix
new file mode 100644
index 000000000000..edb0ebbbe2d3
--- /dev/null
+++ b/pkgs/by-name/ys/ysort/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "ysort";
+  version = "1.2.7";
+
+  src = fetchFromGitHub {
+    owner = "DrackThor";
+    repo = "ysort";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5SxyIux25GVrfVwpeDi7IZRNt3NbDPkrrhrSFsbI/Xc=";
+  };
+
+  vendorHash = "sha256-6B9O6ho4COpJy4HlkzQ0lk+ieezRO3xg9LyLHzoxYzc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/drackthor/ysort/internal/version.BuildVersion=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ysort \
+      --bash <($out/bin/ysort completion bash) \
+      --fish <($out/bin/ysort completion fish) \
+      --zsh <($out/bin/ysort completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Sort YAML files alphabetically by key while preserving structure and comments";
+    homepage = "https://github.com/DrackThor/ysort";
+    changelog = "https://github.com/DrackThor/ysort/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drackthor ];
+    mainProgram = "ysort";
+  };
+})
