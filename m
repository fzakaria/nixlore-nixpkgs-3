From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] melonloader-installer: add aarch64-linux support
Date: Thu, 24 Dec 2026 20:38:43 +0000
Message-ID: <607034.patch.f3fd49a08049@nixpkgs.nixlore.dev>
In-Reply-To: <607034@nixpkgs.nixlore.dev>
References: <607034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607034/commits/f3fd49a080496962144b382e1e71eb61ca0d1551
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonloader-installer/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonloader-installer/package.nix b/pkgs/by-name/me/melonloader-installer/package.nix
index c2a3cd50ebd6..d85cb98929fc 100644
--- a/pkgs/by-name/me/melonloader-installer/package.nix
+++ b/pkgs/by-name/me/melonloader-installer/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildDotnetModule,
   fetchFromGitHub,
   copyDesktopItems,
@@ -42,7 +43,7 @@ buildDotnetModule (finalAttrs: {
   nativeBuildInputs = [ copyDesktopItems ];
 
   postInstall = ''
-    install -Dm644 Resources/ML_Icon.png $out/share/icons/MelonLoader.Installer.Linux.png
+    install -Dm644 Resources/ML_Icon.png $out/share/icons/${finalAttrs.meta.mainProgram}.png
   '';
 
   desktopItems = [
@@ -67,7 +68,14 @@ buildDotnetModule (finalAttrs: {
     changelog = "https://github.com/LavaGang/MelonLoader.Installer/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ WillemToorenburgh ];
-    mainProgram = "MelonLoader.Installer.Linux";
-    platforms = [ "x86_64-linux" ];
+    mainProgram =
+      if stdenv.hostPlatform.isAarch64 then
+        "MelonLoader.Installer.Linux.arm64"
+      else
+        "MelonLoader.Installer.Linux";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 })
