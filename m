From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipcat: 0.28.0 -> 0.29.0
Date: Mon, 21 Dec 2026 18:33:30 +0000
Message-ID: <605642.patch.e39618353266@nixpkgs.nixlore.dev>
In-Reply-To: <605642@nixpkgs.nixlore.dev>
References: <605642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605642/commits/e39618353266ebff6713f62530132d59e45b36d3
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipcat/package.nix | 69 ++++++++++++++++++++++++++---
 1 file changed, 64 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
index 54ce6c24c12c..6f9f09e73774 100644
--- a/pkgs/by-name/cl/clipcat/package.nix
+++ b/pkgs/by-name/cl/clipcat/package.nix
@@ -3,14 +3,25 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  makeBinaryWrapper,
+  pkg-config,
   protobuf,
   installShellFiles,
+  libGL,
+  libxkbcommon,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  libxcb,
+  dbus,
   writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clipcat";
-  version = "0.28.0";
+  version = "0.29.0";
 
   __structuredAttrs = true;
 
@@ -18,29 +29,57 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "xrelkd";
     repo = "clipcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xeaMe6bagdCazFAqkEPiYiwNXgIevawJiEccsu6e0js=";
+    hash = "sha256-UMBo1v2HVnSF1+E0O5/Oym45/gmd+0Ng9GpsEMq8mi8=";
   };
 
-  cargoHash = "sha256-LW7alk356apul+H+gHxKXeLB3wNb1z4nOw0t4U53Oeg=";
+  cargoHash = "sha256-+KX/rROHtV9+CrG8yuInrlOlhe+aiIZRkOrEN8yf2fg=";
 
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
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
+    libGL
+    libxkbcommon
+    wayland
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+    libxcb
+  ];
+
   checkFlags = [
     # Some test cases interact with X11, skip them
     "--skip=test_x11_clipboard"
     "--skip=test_x11_primary"
   ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    for cmd in clipcatd clipcatctl clipcat-menu clipcat-notify; do
+  postInstall = ''
+    install -Dm644 assets/desktop/clipcat-gui.desktop \
+      $out/share/applications/clipcat-gui.desktop
+
+    for size in 16 22 24 32 48 64 128 256 512; do
+      install -Dm644 "assets/icons/hicolor/''${size}x''${size}/apps/clipcat.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/clipcat.png"
+    done
+
+    install -Dm644 assets/icons/hicolor/scalable/apps/clipcat-tray.svg \
+      $out/share/icons/hicolor/scalable/apps/clipcat-tray.svg
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for cmd in clipcatd clipcatctl clipcat-menu clipcat-notify clipcat-gui; do
       installShellCompletion --cmd $cmd \
         --bash <($out/bin/$cmd completions bash) \
         --fish <($out/bin/$cmd completions fish) \
@@ -48,6 +87,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    for program in clipcatd clipcat-notify; do
+      wrapProgram "$out/bin/$program" \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
+    done
+
+    wrapProgram $out/bin/clipcat-gui \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libGL
+          libxkbcommon
+          wayland
+          libx11
+          libxcursor
+          libxi
+          libxrandr
+        ]
+      }"
+  '';
+
   meta = {
     description = "Clipboard Manager written in Rust Programming Language";
     homepage = "https://github.com/xrelkd/clipcat";
