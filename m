From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipcat: 0.28.0 -> 0.29.2
Date: Mon, 21 Dec 2026 18:33:30 +0000
Message-ID: <605642.patch.9ee289ab10b7@nixpkgs.nixlore.dev>
In-Reply-To: <605642@nixpkgs.nixlore.dev>
References: <605642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605642/commits/9ee289ab10b7e0408e48f12605789cb1b6f24624
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221183330.A0ZWX6n_9hnl1ApDWdAT2KdjbMbxvEObGtLx7GGyJTQ@z>

Diff: https://github.com/xrelkd/clipcat/compare/v0.28.0...v0.29.2
---
 pkgs/by-name/cl/clipcat/package.nix | 93 ++++++++++++++++++++++++-----
 1 file changed, 79 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
index 54ce6c24c12c..7be7bcd16dd1 100644
--- a/pkgs/by-name/cl/clipcat/package.nix
+++ b/pkgs/by-name/cl/clipcat/package.nix
@@ -3,14 +3,25 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
-  protobuf,
+  makeBinaryWrapper,
   installShellFiles,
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
   writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clipcat";
-  version = "0.28.0";
+  version = "0.29.2";
 
   __structuredAttrs = true;
 
@@ -18,34 +29,88 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "xrelkd";
     repo = "clipcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xeaMe6bagdCazFAqkEPiYiwNXgIevawJiEccsu6e0js=";
+    hash = "sha256-uJbZNrJoQmb+3RuPPrERU1Vzhe6h1e1znDwCgAnL670=";
   };
 
-  cargoHash = "sha256-LW7alk356apul+H+gHxKXeLB3wNb1z4nOw0t4U53Oeg=";
+  cargoHash = "sha256-hFuiXGoUWbqAd6QNPPnEZ2AGmECLUlz09Wq82GHoK2o=";
 
   nativeBuildInputs = [
+    pkg-config
     protobuf
     installShellFiles
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    makeBinaryWrapper
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # fix following error on darwin:
     # objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
     writableTmpDirAsHomeHook
   ];
 
-  checkFlags = [
-    # Some test cases interact with X11, skip them
-    "--skip=test_x11_clipboard"
-    "--skip=test_x11_primary"
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
+    libGL
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    wayland
   ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    for cmd in clipcatd clipcatctl clipcat-menu clipcat-notify; do
-      installShellCompletion --cmd $cmd \
-        --bash <($out/bin/$cmd completions bash) \
-        --fish <($out/bin/$cmd completions fish) \
-        --zsh  <($out/bin/$cmd completions zsh)
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      for cmd in clipcatd clipcatctl clipcat-menu clipcat-notify clipcat-gui; do
+        installShellCompletion --cmd $cmd \
+          --bash <($out/bin/$cmd completions bash) \
+          --fish <($out/bin/$cmd completions fish) \
+          --zsh  <($out/bin/$cmd completions zsh)
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      if [ -f assets/desktop/clipcat-gui.desktop ]; then
+        install -Dm644 assets/desktop/clipcat-gui.desktop \
+          $out/share/applications/clipcat-gui.desktop
+        substituteInPlace $out/share/applications/clipcat-gui.desktop \
+          --replace-fail "Exec=clipcat-gui" "Exec=$out/bin/clipcat-gui"
+      fi
+
+      for size in 16 22 24 32 48 64 128 256 512; do
+        icon="assets/icons/hicolor/''${size}x''${size}/apps/clipcat.png"
+        if [ -f "$icon" ]; then
+          install -Dm644 "$icon" \
+            "$out/share/icons/hicolor/''${size}x''${size}/apps/clipcat.png"
+        fi
+      done
+
+      tray_icon="assets/icons/hicolor/scalable/apps/clipcat-tray.svg"
+      if [ -f "$tray_icon" ]; then
+        install -Dm644 "$tray_icon" \
+          "$out/share/icons/hicolor/scalable/apps/clipcat-tray.svg"
+      fi
+    '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    for program in clipcatd clipcat-notify; do
+      wrapProgram "$out/bin/$program" \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
     done
+
+    wrapProgram "$out/bin/clipcat-gui" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libGL
+          libx11
+          libxcb
+          libxcursor
+          libxi
+          libxkbcommon
+          libxrandr
+          wayland
+        ]
+      }"
   '';
 
   meta = {
