From: "ulic-youthlic" <ulic.youthlic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dioxionary: drop
Date: Thu, 17 Dec 2026 02:29:27 +0000
Message-ID: <603487.patch.21ec077c57ac@nixpkgs.nixlore.dev>
In-Reply-To: <603487@nixpkgs.nixlore.dev>
References: <603487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603487/commits/21ec077c57ac511929003897a9afbb645362d49b
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dioxionary/package.nix | 64 --------------------------
 1 file changed, 64 deletions(-)
 delete mode 100644 pkgs/by-name/di/dioxionary/package.nix

diff --git a/pkgs/by-name/di/dioxionary/package.nix b/pkgs/by-name/di/dioxionary/package.nix
deleted file mode 100644
index 5b9db1dcde22..000000000000
--- a/pkgs/by-name/di/dioxionary/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  libgit2,
-  openssl,
-  sqlite,
-  stdenv,
-  installShellFiles,
-  nix-update-script,
-  versionCheckHook,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "dioxionary";
-  version = "1.2.0";
-  src = fetchFromGitHub {
-    owner = "vaaandark";
-    repo = "dioxionary";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-xIieWhT/a5dZ+UPfsMWtgwru5nkUdzr8/0pOiqCSnqo=";
-    # enable fetchSubmodules since the tests require dictionaries from the submodules
-    fetchSubmodules = true;
-  };
-
-  cargoHash = "sha256-YFx8V86awxVUX83bNLHRP6nIBZGHck/0ywriBgVqvxY=";
-
-  nativeBuildInputs = [
-    pkg-config
-    installShellFiles
-  ];
-  buildInputs = [
-    libgit2
-    openssl.dev
-    sqlite
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd dioxionary \
-      --bash <($out/bin/dioxionary completion bash) \
-      --zsh <($out/bin/dioxionary completion zsh) \
-      --fish <($out/bin/dioxionary completion fish)
-  '';
-
-  checkFlags = [
-    # skip these tests since they require internet access
-    "--skip=dict::online::test::look_up_online_by_chinese"
-    "--skip=dict::online::test::look_up_online_by_english"
-  ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Rusty stardict. Enables terminal-based word lookup and vocabulary memorization using offline or online dictionaries";
-    homepage = "https://github.com/vaaandark/dioxionary";
-    changelog = "https://github.com/vaaandark/dioxionary/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ ulic-youthlic ];
-    mainProgram = "dioxionary";
-  };
-})
