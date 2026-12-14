From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny-wii-backup-manager: 6.2.0 -> 6.3.0
Date: Mon, 14 Dec 2026 12:07:40 +0000
Message-ID: <602296.patch.e6dee1142dd6@nixpkgs.nixlore.dev>
In-Reply-To: <602296@nixpkgs.nixlore.dev>
References: <602296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602296/commits/e6dee1142dd612e248d0bfd4c37df428a2b50324
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ti/tiny-wii-backup-manager/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
index 8f09acb0a328..ab71aaa38e99 100644
--- a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
+++ b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
@@ -12,7 +12,7 @@
   nix-update-script,
   openssl,
   pkg-config,
-  rustPlatform,
+  rustPackages_1_100,
   vulkan-loader,
   wayland,
   xdg-utils,
@@ -22,9 +22,10 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+# Cargo.toml has rust-version = "1.100"
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tiny-wii-backup-manager";
-  version = "6.2.0";
+  version = "6.3.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -33,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mq1";
     repo = "TinyWiiBackupManager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-df4MYTBiDDaFNfCakJ68Xjjnvbw23zixoSi9ZW5F7Js=";
+    hash = "sha256-o8wZSVoYn7S+y//ZSiHFXxlzUEhtwXoOrm7NKgN+9Hg=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  cargoHash = "sha256-ljildHQccDyZlbJyrS38FZLY2bgDomkwHHTAJ6JdHQ4=";
+  cargoHash = "sha256-Yf9Pd/Lboo5ZoX0sbWSH3Vot+YBoqsvUDFJiFVXhQ+E=";
 
   # Upstream does not currently ship tests.
   doCheck = false;
@@ -65,7 +66,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -r package/linux/AppDir/usr/share/icons/hicolor $out/share/icons/
 
     wrapProgram $out/bin/TinyWiiBackupManager \
-      --set-default TWBM_DISABLE_UPDATES 1 \
       --prefix PATH : ${
         lib.makeBinPath [
           xdg-utils
