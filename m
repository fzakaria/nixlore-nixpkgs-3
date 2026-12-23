From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] theforceengine: 1.22.420 -> 1.30.100
Date: Wed, 23 Dec 2026 21:16:05 +0000
Message-ID: <606638.patch.6677521fbe1d@nixpkgs.nixlore.dev>
In-Reply-To: <606638@nixpkgs.nixlore.dev>
References: <606638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606638/commits/6677521fbe1dffa58319de546d4500d1a1f64213
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TheForceEngine/TheForceEngine/compare/v1.22.420...v.1.30.100
Changelog: https://github.com/TheForceEngine/TheForceEngine/releases/tag/v.1.30.100
---
 pkgs/by-name/th/theforceengine/package.nix | 26 ++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/th/theforceengine/package.nix b/pkgs/by-name/th/theforceengine/package.nix
index a6823c9f6445..bbd3f71419b8 100644
--- a/pkgs/by-name/th/theforceengine/package.nix
+++ b/pkgs/by-name/th/theforceengine/package.nix
@@ -5,16 +5,21 @@
   SDL2,
   SDL2_image,
   cmake,
+  libogg,
+  libtheora,
+  libvorbis,
   libx11,
+  nix-update-script,
   pkg-config,
   rtmidi,
+  xdg-utils,
   zenity,
   withEditor ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "theforceengine";
-  version = "1.22.420";
+  version = "1.30.100";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,18 +27,22 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "TheForceEngine";
     repo = "TheForceEngine";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8JhaCIJgyaikoDLesshKiIhOO6OFis0xBYDq4vio4F4=";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-z8yQS8FfbrhI6ZyaGBYAAkqd+jsIXtW70b8HZ4Fumik=";
   };
 
   # use nix store path instead of hardcoded /usr/share for support data
   # use zenity from nix store
+  # upstream's gitVersion.h is stale
   postPatch = ''
     substituteInPlace TheForceEngine/TFE_FileSystem/paths-posix.cpp \
       --replace-fail "/usr/share" "$out/share"
     substituteInPlace TheForceEngine/TFE_Ui/portable-file-dialogs.h \
       --replace-fail 'check_program("zenity")' 'check_program("${lib.getExe zenity}")' \
       --replace-fail 'flags(flag::has_zenity) ? "zenity"' 'flags(flag::has_zenity) ? "${lib.getExe zenity}"'
+    substituteInPlace TheForceEngine/TFE_System/system.cpp \
+      --replace-fail 'execlp("xdg-open"' 'execlp("${lib.getExe' xdg-utils "xdg-open"}"'
+    echo 'const char c_gitVersion[] = "${finalAttrs.version}";' > TheForceEngine/gitVersion.h
   '';
 
   nativeBuildInputs = [
@@ -44,15 +53,24 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     SDL2_image
+    libogg
+    libtheora
+    libvorbis
     libx11
     rtmidi
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_EDITOR" withEditor)
+    (lib.cmakeBool "ENABLE_OGV_CUTSCENES" true)
   ];
 
-  hardeningDisable = [ "format" ];
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex=v\\.?(.*)"
+    ];
+  };
 
   meta = {
     description = "Modern \"Jedi Engine\" replacement supporting Dark Forces, mods, and in the future, Outlaws";
