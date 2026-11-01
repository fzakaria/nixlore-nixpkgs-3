From: "Gabriel Santos" <gabrielsantosdesouza@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnidiff: init at 0.8.0
Date: Sun, 01 Nov 2026 20:35:56 +0000
Message-ID: <581923.patch.8c55a45cb739@nixpkgs.nixlore.dev>
In-Reply-To: <581923@nixpkgs.nixlore.dev>
References: <581923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581923/commits/8c55a45cb7394c0f946c98c89c2573ab5915e2be
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnidiff/package.nix | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/om/omnidiff/package.nix

diff --git a/pkgs/by-name/om/omnidiff/package.nix b/pkgs/by-name/om/omnidiff/package.nix
new file mode 100644
index 000000000000..e7e93dedd87a
--- /dev/null
+++ b/pkgs/by-name/om/omnidiff/package.nix
@@ -0,0 +1,62 @@
+{
+  fetchFromGitHub,
+  git,
+  installShellFiles,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "omnidiff";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ivankovic";
+    repo = "omnidiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eaPFPDBaYGijU5z4QQL+UGz+8gSRU26wJKb/Ex0fems=";
+  };
+
+  cargoHash = "sha256-Mhja7RJtgXTqlwGdJGbFZQs1PNmmZ0+TS/yTKdTp8/c=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [ git ];
+
+  cargoBuildFlags = [
+    "--bin"
+    "omnidiff"
+  ];
+
+  cargoTestFlags = [
+    "--lib"
+    "omnidiff"
+  ];
+
+  useNextest = true;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/omnidiff util man > omnidiff.1
+    installManPage omnidiff.1
+    installShellCompletion --cmd omnidiff \
+      --bash <($out/bin/omnidiff util completions bash) \
+      --zsh <($out/bin/omnidiff util completions zsh) \
+      --fish <($out/bin/omnidiff util completions fish)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Content-aware diff tool";
+    homepage = "https://ivankovic.github.io/omnidiff/";
+    changelog = "https://github.com/ivankovic/omnidiff/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ gs-101 ];
+    mainProgram = "omnidiff";
+    platforms = lib.platforms.linux ++ lib.platforms.windows;
+  };
+})
