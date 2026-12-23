From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] theforceengine: modernize
Date: Wed, 23 Dec 2026 21:16:04 +0000
Message-ID: <606638.patch.7e046985cfd8@nixpkgs.nixlore.dev>
In-Reply-To: <606638@nixpkgs.nixlore.dev>
References: <606638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606638/commits/7e046985cfd82483b09e20e7839385afb5bb7c9e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theforceengine/package.nix | 43 ++++++++++------------
 1 file changed, 19 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/th/theforceengine/package.nix b/pkgs/by-name/th/theforceengine/package.nix
index 427871e761ab..a6823c9f6445 100644
--- a/pkgs/by-name/th/theforceengine/package.nix
+++ b/pkgs/by-name/th/theforceengine/package.nix
@@ -4,21 +4,21 @@
   fetchFromGitHub,
   SDL2,
   SDL2_image,
-  libx11,
-  rtaudio,
-  rtmidi,
-  glew,
-  alsa-lib,
-  angelscript,
   cmake,
+  libx11,
   pkg-config,
+  rtmidi,
   zenity,
   withEditor ? true,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "theforceengine";
   version = "1.22.420";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "TheForceEngine";
     repo = "TheForceEngine";
@@ -26,6 +26,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8JhaCIJgyaikoDLesshKiIhOO6OFis0xBYDq4vio4F4=";
   };
 
+  # use nix store path instead of hardcoded /usr/share for support data
+  # use zenity from nix store
+  postPatch = ''
+    substituteInPlace TheForceEngine/TFE_FileSystem/paths-posix.cpp \
+      --replace-fail "/usr/share" "$out/share"
+    substituteInPlace TheForceEngine/TFE_Ui/portable-file-dialogs.h \
+      --replace-fail 'check_program("zenity")' 'check_program("${lib.getExe zenity}")' \
+      --replace-fail 'flags(flag::has_zenity) ? "zenity"' 'flags(flag::has_zenity) ? "${lib.getExe zenity}"'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -35,37 +45,22 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_image
     libx11
-    rtaudio
     rtmidi
-    glew
-    alsa-lib
-    angelscript
-    zenity
   ];
 
-  hardeningDisable = [ "format" ];
-
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_EDITOR" withEditor)
   ];
 
-  prePatch = ''
-    # use nix store path instead of hardcoded /usr/share for support data
-    substituteInPlace TheForceEngine/TFE_FileSystem/paths-posix.cpp \
-      --replace-fail "/usr/share" "$out/share"
-
-    # use zenity from nix store
-    substituteInPlace TheForceEngine/TFE_Ui/portable-file-dialogs.h \
-      --replace-fail "check_program(\"zenity\")" "check_program(\"${lib.getExe zenity}\")" \
-      --replace-fail "flags(flag::has_zenity) ? \"zenity\"" "flags(flag::has_zenity) ? \"${lib.getExe zenity}\""
-  '';
+  hardeningDisable = [ "format" ];
 
   meta = {
     description = "Modern \"Jedi Engine\" replacement supporting Dark Forces, mods, and in the future, Outlaws";
-    mainProgram = "theforceengine";
     homepage = "https://theforceengine.github.io";
+    changelog = "https://github.com/TheForceEngine/TheForceEngine/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ devusb ];
     platforms = lib.platforms.linux;
+    mainProgram = "theforceengine";
   };
 })
