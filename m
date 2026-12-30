From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ludusavi: modernize
Date: Wed, 30 Dec 2026 18:03:53 +0000
Message-ID: <609515.patch.24f4c9e991b0@nixpkgs.nixlore.dev>
In-Reply-To: <609515@nixpkgs.nixlore.dev>
References: <609515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609515/commits/24f4c9e991b0834b56b045194ad4260deb47f6b5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludusavi/package.nix | 88 ++++++++++++----------------
 1 file changed, 38 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 589720019447..5efc4a42572e 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -1,27 +1,22 @@
 {
   lib,
   stdenv,
-  rustPlatform,
   fetchFromGitHub,
+  bzip2,
   desktopToDarwinBundle,
+  gtk3,
   installShellFiles,
-  cmake,
-  pkg-config,
-  makeWrapper,
-  wrapGAppsHook3,
-  bzip2,
   libGL,
-  libx11,
   libxkbcommon,
-  libxcursor,
-  libxi,
-  libxcb,
-  vulkan-loader,
-  wayland,
-  gtk3,
-  glib,
+  makeBinaryWrapper,
+  nix-update-script,
+  pkg-config,
   rclone,
+  rustPlatform,
   sqlite,
+  versionCheckHook,
+  vulkan-loader,
+  wrapGAppsHook3,
   zstd,
 }:
 
@@ -29,6 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ludusavi";
   version = "0.31.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mtkennerly";
     repo = "ludusavi";
@@ -36,15 +33,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-S2yN0WLG2tUxkqR9xe466VE+QgDQcSNgyNjvjTjTY7Q=";
   };
 
-  cargoHash = "sha256-nRqyzRl10xRMLR5hxSaaMxBArgScoV2/iCvMkN9zH/4=";
-
-  dontWrapGApps = true;
-
   nativeBuildInputs = [
-    cmake
     installShellFiles
+    makeBinaryWrapper
     pkg-config
-    makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
@@ -54,25 +46,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sqlite
     zstd
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    gtk3
-    glib
-  ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ gtk3 ];
+
+  cargoHash = "sha256-nRqyzRl10xRMLR5hxSaaMxBArgScoV2/iCvMkN9zH/4=";
 
   postInstall = ''
-    install -Dm644 assets/linux/com.mtkennerly.ludusavi.metainfo.xml -t \
-      "$out/share/metainfo/"
+    install -Dm644 assets/linux/com.mtkennerly.ludusavi.metainfo.xml -t $out/share/metainfo
+    install -Dm644 assets/linux/com.mtkennerly.ludusavi.desktop -t $out/share/applications
+    install -Dm644 assets/icon.svg $out/share/icons/hicolor/scalable/apps/com.mtkennerly.ludusavi.svg
   ''
   # desktopToDarwinBundle upscales any PNG it finds instead of rasterizing the SVG
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 assets/icon.png \
-      "$out/share/icons/hicolor/64x64/apps/com.mtkennerly.ludusavi.png"
-  ''
-  + ''
-    install -Dm644 assets/icon.svg \
-      "$out/share/icons/hicolor/scalable/apps/com.mtkennerly.ludusavi.svg"
-    install -Dm644 "assets/linux/com.mtkennerly.ludusavi.desktop" -t "$out/share/applications/"
-    install -Dm644 LICENSE -t "$out/share/licenses/ludusavi/"
+    install -Dm644 assets/icon.png $out/share/icons/hicolor/64x64/apps/com.mtkennerly.ludusavi.png
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd ludusavi \
@@ -81,36 +66,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/ludusavi complete zsh)
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   postFixup =
-    let
-      libPath = lib.makeLibraryPath [
-        libGL
-        vulkan-loader
-        libx11
-        libxkbcommon
-        wayland
-        libxcursor
-        libxi
-        libxcb
-      ];
-    in
     lib.optionalString stdenv.hostPlatform.isLinux ''
-      patchelf --add-rpath "${libPath}" "$out/bin/ludusavi"
+      patchelf $out/bin/ludusavi --add-rpath ${
+        lib.makeLibraryPath [
+          libGL
+          libxkbcommon
+          vulkan-loader
+        ]
+      }
     ''
     + ''
-      wrapProgram $out/bin/ludusavi --prefix PATH : ${lib.makeBinPath [ rclone ]} "''${gappsWrapperArgs[@]}"
+      wrapProgram $out/bin/ludusavi \
+        --suffix PATH : ${lib.makeBinPath [ rclone ]} \
+        "''${gappsWrapperArgs[@]}"
     '';
 
+  dontWrapGApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Backup tool for PC game saves";
     homepage = "https://github.com/mtkennerly/ludusavi";
-    changelog = "https://github.com/mtkennerly/ludusavi/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/mtkennerly/ludusavi/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       pasqui23
       megheaiulian
     ];
-    mainProgram = "ludusavi";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "ludusavi";
   };
 })
