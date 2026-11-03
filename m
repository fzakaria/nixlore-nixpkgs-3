From: "devmobasa" <4170275+devmobasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wayscriber: 0.9.21 -> 0.9.33
Date: Tue, 03 Nov 2026 18:29:44 +0000
Message-ID: <582779.patch.1cf6b30decec@nixpkgs.nixlore.dev>
In-Reply-To: <582779@nixpkgs.nixlore.dev>
References: <582779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779/commits/1cf6b30dececdf229e33415dd1bd1ac6ea8fc73d
X-GitHub-Login: devmobasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini Neon
---
 pkgs/by-name/wa/wayscriber/package.nix | 77 ++++++++++++++++++++++----
 1 file changed, 66 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
index bd388a51b885..566f9a15d24f 100644
--- a/pkgs/by-name/wa/wayscriber/package.nix
+++ b/pkgs/by-name/wa/wayscriber/package.nix
@@ -4,33 +4,88 @@
   fetchFromGitHub,
   nix-update-script,
   pkg-config,
-  pango,
+  runtimeShell,
+  wrapGAppsHook4,
+  cairo,
+  grim,
+  gtk4,
+  gtk4-layer-shell,
   libxkbcommon,
+  pango,
+  slurp,
+  wayland,
+  wl-clipboard,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayscriber";
-  version = "0.9.21";
+  version = "0.9.33";
 
   src = fetchFromGitHub {
     owner = "devmobasa";
     repo = "wayscriber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g9LFceW05miR6PyHb6p3RvB1mnhAI/V/AeAYtmGplSA=";
+    hash = "sha256-3KzXoo3Kf5lwzfVBE0df+oxXW1l0hsHABaCjYJR+FKM=";
   };
-  nativeBuildInputs = [ pkg-config ];
+
+  env.WAYSCRIBER_NO_UPDATE_CHECK = "1";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  # The GTK inputs are required by the default `toolbar-gtk` feature.
   buildInputs = [
-    pango
+    cairo
+    gtk4
+    gtk4-layer-shell
     libxkbcommon
+    pango
+    wayland
   ];
-  cargoHash = "sha256-QNzUjY3k8OLsOLzMuEKFy1xcAHVsUOQMipL0c3T7tsY=";
+
+  cargoHash = "sha256-FcvxDSYSIrqEyriCnnqa0Jlb0tM6C4Rkg1PJ4iWN47U=";
+
+  # The test suite needs poppler, dbus-daemon, setsid, and installed fonts, and
+  # upstream runs it serially because parallel render tests race in the native
+  # font stack. Upstream CI runs the full suite.
+  doCheck = false;
 
   postInstall = ''
-    install -Dm644 packaging/wayscriber.desktop -t $out/share/applications
-    for size in 16 22 24 64 128; do
-      install -Dm644 packaging/icons/wayscriber-$size.png \
-        $out/share/icons/hicolor/''${size}x''${size}/apps/wayscriber.png
+    install -Dm644 packaging/wayscriber.desktop \
+      $out/share/applications/wayscriber.desktop
+    install -Dm644 packaging/wayscriber.service \
+      $out/lib/systemd/user/wayscriber.service
+    substituteInPlace $out/lib/systemd/user/wayscriber.service \
+      --replace-fail "/bin/sh" "${runtimeShell}" \
+      --replace-fail "/usr/bin/wayscriber" "$out/bin/wayscriber" \
+      --replace-fail "/usr/local/bin:/usr/bin:/bin" \
+      "/run/current-system/sw/bin:/etc/profiles/per-user/%u/bin:%h/.nix-profile/bin"
+
+    for size in 16 19 22 24 38 64 128; do
+      for category in apps status; do
+        install -Dm644 packaging/icons/wayscriber-$size.png \
+          $out/share/icons/hicolor/''${size}x''${size}/$category/wayscriber.png
+      done
     done
+
+    install -Dm644 packaging/icons/wayscriber.svg \
+      $out/share/icons/hicolor/scalable/apps/wayscriber.svg
+    install -Dm644 packaging/icons/wayscriber-symbolic.svg \
+      $out/share/icons/hicolor/symbolic/apps/wayscriber-symbolic.svg
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --suffix PATH : "${
+        lib.makeBinPath [
+          grim
+          slurp
+          wl-clipboard
+        ]
+      }"
+    )
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -38,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "ZoomIt-like screen annotation tool for Wayland compositors, written in Rust";
     homepage = "https://wayscriber.com";
-    changelog = "https://github.com/devmobasa/wayscriber/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/devmobasa/wayscriber/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       leiserfg
