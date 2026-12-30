From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsynapsed: Add udev check hook
Date: Wed, 30 Dec 2026 18:03:33 +0000
Message-ID: <609514.patch.febad119a8f3@nixpkgs.nixlore.dev>
In-Reply-To: <609514@nixpkgs.nixlore.dev>
References: <609514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609514/commits/febad119a8f3a7979f0718450e9bad1c980d2fb6
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsynapsed/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/un/unsynapsed/package.nix b/pkgs/by-name/un/unsynapsed/package.nix
index 875a6f741c7c..61afae4c7dab 100644
--- a/pkgs/by-name/un/unsynapsed/package.nix
+++ b/pkgs/by-name/un/unsynapsed/package.nix
@@ -18,6 +18,7 @@
   pipewire,
   sqlite,
   runCommand,
+  udevCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -96,6 +97,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     patchelf $out/bin/UnSynapsed --add-rpath ${runtimeLibPath}
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ udevCheckHook ];
+
   desktopItems = [
     (makeDesktopItem {
       # NOTE: Wayland clients expect the APP_ID match the name of the desktop file.
