From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zsnes2: 2.2.2 -> 2.3.10
Date: Tue, 22 Dec 2026 14:37:12 +0000
Message-ID: <605995.patch.4f9e6c4cee66@nixpkgs.nixlore.dev>
In-Reply-To: <605995@nixpkgs.nixlore.dev>
References: <605995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605995/commits/4f9e6c4cee663d46b2b8f95613bdcfa641691637
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/zs/zsnes2/package.nix | 72 +++++++++++++++---------------
 1 file changed, 37 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/zs/zsnes2/package.nix b/pkgs/by-name/zs/zsnes2/package.nix
index fd0af619af0f..4270ac5baca7 100644
--- a/pkgs/by-name/zs/zsnes2/package.nix
+++ b/pkgs/by-name/zs/zsnes2/package.nix
@@ -1,64 +1,66 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  pkgsi686Linux,
+  pkg-config,
+  python3,
+  libGL,
+  libpng,
+  pipewire,
+  sdl3,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
-pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zsnes2";
-  version = "2.2.2";
+  version = "2.3.10";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "zsnes";
-    tag = finalAttrs.version;
-    hash = "sha256-GmfCqMwdGVlWlmWKYjpgdnH79nh6R0wsIujRTpABj44=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FidE+T80RuuNm6OJztbRclSexCmMMofiJ7zqDmGS6Rc=";
   };
 
   nativeBuildInputs = [
-    pkgsi686Linux.nasm
-    pkgsi686Linux.pkg-config
-    pkgsi686Linux.python3
-    pkgsi686Linux.udevCheckHook
+    pkg-config
+    python3
   ];
 
   buildInputs = [
-    (pkgsi686Linux.sdl3.overrideAttrs (oldAttrs: {
-      doCheck = false;
-    }))
-    pkgsi686Linux.libGL
-    pkgsi686Linux.libGLU
-    pkgsi686Linux.libpng
-    pkgsi686Linux.libx11
-    pkgsi686Linux.zlib
+    libGL
+    libpng
+    pipewire
+    sdl3
   ];
 
-  dontConfigure = true;
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Until upstream fixes the issues...
-    "-Wp,-D_FORTIFY_SOURCE=0"
-  ];
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
 
-  installFlags = [
-    "PREFIX=${placeholder "out"}"
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  postInstall = ''
-    install -Dm644 linux/zsnes.desktop $out/share/applications/zsnes.desktop
-    install -Dm644 icons/16x16x32.png $out/share/icons/hicolor/16x16/apps/zsnes.png
-    install -Dm644 icons/32x32x32.png $out/share/icons/hicolor/32x32/apps/zsnes.png
-    install -Dm644 icons/48x48x32.png $out/share/icons/hicolor/48x48/apps/zsnes.png
-    install -Dm644 icons/64x64x32.png $out/share/icons/hicolor/64x64/apps/zsnes.png
-  '';
+  versionCheckKeepEnvironment = [ "HOME" ];
 
-  doInstallCheck = true;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/xyproto/zsnes";
     description = "Maintained fork of zsnes";
-    license = lib.licenses.gpl2Plus;
+    homepage = "https://github.com/xyproto/zsnes";
+    changelog = "https://github.com/xyproto/zsnes/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Only;
     maintainers = [ ];
-    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;
+    mainProgram = "zsnes";
+    platforms = lib.platforms.linux;
   };
 })
