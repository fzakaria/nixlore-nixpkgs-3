From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] melonloader-installer: modernize
Date: Thu, 24 Dec 2026 20:38:41 +0000
Message-ID: <607034.patch.3e57ec06e3e7@nixpkgs.nixlore.dev>
In-Reply-To: <607034@nixpkgs.nixlore.dev>
References: <607034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607034/commits/3e57ec06e3e7d10ebf8076aad336bdbd1c36559d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-auto-updates.patch                | 17 --------
 .../me/melonloader-installer/package.nix      | 42 ++++++++++---------
 2 files changed, 22 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/me/melonloader-installer/disable-auto-updates.patch

diff --git a/pkgs/by-name/me/melonloader-installer/disable-auto-updates.patch b/pkgs/by-name/me/melonloader-installer/disable-auto-updates.patch
deleted file mode 100644
index 03e73a1ffc8e..000000000000
--- a/pkgs/by-name/me/melonloader-installer/disable-auto-updates.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-Index: MelonLoader.Installer/Updater.cs
-IDEA additional info:
-Subsystem: com.intellij.openapi.diff.impl.patch.CharsetEP
-<+>UTF-8
-===================================================================
-diff --git a/MelonLoader.Installer/Updater.cs b/MelonLoader.Installer/Updater.cs
---- a/MelonLoader.Installer/Updater.cs	(revision 617af4f21813ab4e997effdd6ee78a52ad22b59e)
-+++ b/MelonLoader.Installer/Updater.cs	(date 1779144321145)
-@@ -18,7 +18,7 @@
-             return null;
- 
-         // Don't auto-update on CI builds
--        if (Program.Version.Revision > 0)
-+        if (true)
-         {
-             State = UpdateState.AlreadyChecked;
-             return null;
diff --git a/pkgs/by-name/me/melonloader-installer/package.nix b/pkgs/by-name/me/melonloader-installer/package.nix
index 663479b06b61..c26be86d7068 100644
--- a/pkgs/by-name/me/melonloader-installer/package.nix
+++ b/pkgs/by-name/me/melonloader-installer/package.nix
@@ -1,32 +1,36 @@
 {
+  lib,
+  buildDotnetModule,
   fetchFromGitHub,
+  copyDesktopItems,
   dotnetCorePackages,
-  buildDotnetModule,
   makeDesktopItem,
-  copyDesktopItems,
   nix-update-script,
-  lib,
 }:
-buildDotnetModule rec {
+
+buildDotnetModule (finalAttrs: {
   pname = "melonloader-installer";
   version = "4.4.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "LavaGang";
     repo = "MelonLoader.Installer";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-6nyrHSD3x5Oh50ckDkWq6Fr3x4BFHsT4mn+N5QGJud4=";
   };
 
-  patches = [
-    ./disable-auto-updates.patch
-  ];
-
   postPatch = ''
     substituteInPlace \
       Directory.Build.props \
       MelonLoader.Installer/MelonLoader.Installer.csproj \
       --replace-fail '<TargetFramework>net9.0</' '<TargetFramework>net10.0</'
+
+    # disable self-updater
+    substituteInPlace MelonLoader.Installer/Updater.cs \
+      --replace-fail "Program.Version.Revision > 0" "true"
   '';
 
   projectFile = "MelonLoader.Installer/MelonLoader.Installer.csproj";
@@ -35,9 +39,6 @@ buildDotnetModule rec {
   nugetDeps = ./deps.json;
   selfContainedBuild = true;
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   nativeBuildInputs = [ copyDesktopItems ];
 
   postInstall = ''
@@ -46,26 +47,27 @@ buildDotnetModule rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
+      name = finalAttrs.pname;
       desktopName = "MelonLoader Installer";
-      exec = meta.mainProgram;
-      comment = meta.description;
+      exec = finalAttrs.meta.mainProgram;
+      comment = finalAttrs.meta.description;
       categories = [
         "Game"
         "Utility"
       ];
-      icon = meta.mainProgram;
+      icon = finalAttrs.meta.mainProgram;
     })
   ];
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://melonwiki.xyz";
-    mainProgram = "MelonLoader.Installer.Linux";
     description = "Automated installer for MelonLoader, the universal mod-loader for games built in the Unity Engine";
+    homepage = "https://melonwiki.xyz";
+    changelog = "https://github.com/LavaGang/MelonLoader.Installer/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ WillemToorenburgh ];
+    mainProgram = "MelonLoader.Installer.Linux";
+    platforms = [ "x86_64-linux" ];
   };
-}
+})
