From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipcat: 0.28.0 -> 0.34.0
Date: Mon, 28 Dec 2026 01:58:10 +0000
Message-ID: <608298.patch.014d6ccb6a30@nixpkgs.nixlore.dev>
In-Reply-To: <608298@nixpkgs.nixlore.dev>
References: <608298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608298/commits/014d6ccb6a30413b9a58c4c599365fb15eab2d98
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add Linux graphics/X11/Wayland buildInputs and wrapProgram LD_LIBRARY_PATH for clipcat-gui
  (and Wayland libraries for clipcatd/clipcat-clip/clipcat-notify).
- Install clipcat-clip.
- Install clipcat-gui.
- Install shell completions for clipcat-gui and install desktop entry and icon assets on Linux.
- Update shell completion generation loop to include nushell.
- Set meta.platforms to lib.platforms.linux following upstream dropping macOS support in 0.31.0,
  and drop writableTmpDirAsHomeHook.

Diff: https://github.com/xrelkd/clipcat/compare/v0.28.0...v0.34.0
---
 pkgs/by-name/cl/clipcat/package.nix | 93 ++++++++++++++++++++++-------
 1 file changed, 72 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
index 54ce6c24c12c..38045bce56b6 100644
--- a/pkgs/by-name/cl/clipcat/package.nix
+++ b/pkgs/by-name/cl/clipcat/package.nix
@@ -3,14 +3,37 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
-  protobuf,
+  makeBinaryWrapper,
   installShellFiles,
-  writableTmpDirAsHomeHook,
+  pkg-config,
+  protobuf,
+  dbus,
+  libGL,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  wayland,
 }:
 
+let
+  rpathLibs = lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    wayland
+  ];
+in
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clipcat";
-  version = "0.28.0";
+  version = "0.34.0";
 
   __structuredAttrs = true;
 
@@ -18,41 +41,69 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "xrelkd";
     repo = "clipcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xeaMe6bagdCazFAqkEPiYiwNXgIevawJiEccsu6e0js=";
+    hash = "sha256-tfyTWouZlepxtUsYjSz4xlq0qhGBwVHY7fJlmRD3nnk=";
   };
 
-  cargoHash = "sha256-LW7alk356apul+H+gHxKXeLB3wNb1z4nOw0t4U53Oeg=";
+  cargoHash = "sha256-gySHnsQeuzSngUwSlLIP3SxNEvmbc7Chzm3ll1JXOhU=";
 
   nativeBuildInputs = [
+    pkg-config
     protobuf
     installShellFiles
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # fix following error on darwin:
-    # objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
-    writableTmpDirAsHomeHook
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    makeBinaryWrapper
   ];
 
-  checkFlags = [
-    # Some test cases interact with X11, skip them
-    "--skip=test_x11_clipboard"
-    "--skip=test_x11_primary"
-  ];
+  buildInputs =
+    rpathLibs
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      dbus
+    ];
+
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      for cmd in clipcatd clipcatctl clipcat-clip clipcat-menu clipcat-notify clipcat-gui; do
+        installShellCompletion --cmd $cmd \
+          --bash    <($out/bin/$cmd completions bash) \
+          --fish    <($out/bin/$cmd completions fish) \
+          --zsh     <($out/bin/$cmd completions zsh)  \
+          --nushell <($out/bin/$cmd completions nushell)
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 assets/desktop/clipcat-gui.desktop $out/share/applications/clipcat-gui.desktop
+
+      for size in 16 22 24 32 48 64 128 256 512; do
+        icon="assets/icons/hicolor/''${size}x''${size}/apps/clipcat.png"
+        if [ -f "$icon" ]; then
+          install -Dm644 "$icon" \
+            "$out/share/icons/hicolor/''${size}x''${size}/apps/clipcat.png"
+        fi
+      done
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    for cmd in clipcatd clipcatctl clipcat-menu clipcat-notify; do
-      installShellCompletion --cmd $cmd \
-        --bash <($out/bin/$cmd completions bash) \
-        --fish <($out/bin/$cmd completions fish) \
-        --zsh  <($out/bin/$cmd completions zsh)
+      tray_icon="assets/icons/hicolor/scalable/apps/clipcat-tray.svg"
+      if [ -f "$tray_icon" ]; then
+        install -Dm644 "$tray_icon" \
+          "$out/share/icons/hicolor/scalable/apps/clipcat-tray.svg"
+      fi
+    '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    for program in clipcatd clipcat-clip clipcat-notify; do
+      wrapProgram "$out/bin/$program" \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
     done
+
+    wrapProgram "$out/bin/clipcat-gui" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath rpathLibs}"
   '';
 
   meta = {
     description = "Clipboard Manager written in Rust Programming Language";
     homepage = "https://github.com/xrelkd/clipcat";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       xrelkd
       bot-wxt1221
