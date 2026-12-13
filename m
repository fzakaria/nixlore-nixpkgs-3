From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] bcachefs-tools: fix cross-compilation
Date: Sun, 13 Dec 2026 15:54:56 +0000
Message-ID: <601905.patch.c1be36708f9b@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/c1be36708f9b958b73319d7bc4a89fee5cca1dcd
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell completions are not installed when there is no emulator available
to run the built bcachefs executable.
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 71629f016c8c..362965465634 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
   pkg-config,
   kmod,
@@ -42,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace src/commands/mount.rs src/commands/format_util.rs \
       --replace-fail 'std::process::Command::new("modprobe")' 'std::process::Command::new("${lib.getExe' kmod "modprobe"}")'
+    substituteInPlace Makefile \
+      --replace-fail '$(CARGO) run' '$(CARGO) run --target ${stdenv.buildPlatform.rust.rustcTarget}'
   '';
 
   nativeBuildInputs = [
@@ -93,12 +96,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   versionCheckProgramArg = "version";
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd bcachefs \
-      --bash <($out/sbin/bcachefs completions bash) \
-      --zsh  <($out/sbin/bcachefs completions zsh) \
-      --fish <($out/sbin/bcachefs completions fish)
-  '';
+  postInstall =
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+      emulatorAvailable = stdenv.hostPlatform.emulatorAvailable buildPackages;
+    in
+    lib.optionalString emulatorAvailable ''
+      installShellCompletion --cmd bcachefs \
+        --bash <(${emulator} $out/sbin/bcachefs completions bash) \
+        --zsh  <(${emulator} $out/sbin/bcachefs completions zsh) \
+        --fish <(${emulator} $out/sbin/bcachefs completions fish)
+    '';
 
   outputs = [
     "out"
