From: "devmobasa" <4170275+devmobasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wayscriber: 0.9.21 -> 0.9.33
Date: Tue, 03 Nov 2026 18:29:44 +0000
Message-ID: <582779.patch.2d6a857ebda7@nixpkgs.nixlore.dev>
In-Reply-To: <582779@nixpkgs.nixlore.dev>
References: <582779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779/commits/2d6a857ebda7ffb108262ecb6f725ee6dd442915
X-GitHub-Login: devmobasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/devmobasa/wayscriber/releases/tag/v0.9.33

Since 0.9.22, the default toolbar-gtk feature links GTK4 and
gtk4-layer-shell, so add them along with cairo, wayland, and
wrapGAppsHook4. Disable the check phase - the test suite needs poppler,
dbus-daemon, setsid, and installed fonts, and upstream runs it serially.
Install the desktop entry, systemd user unit, full icon set, and example
config.
---
 pkgs/by-name/wa/wayscriber/package.nix | 72 ++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
index bd388a51b885..4aa16afe16b8 100644
--- a/pkgs/by-name/wa/wayscriber/package.nix
+++ b/pkgs/by-name/wa/wayscriber/package.nix
@@ -4,33 +4,83 @@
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
+        "${
+          lib.makeBinPath [
+            grim
+            slurp
+            wl-clipboard
+          ]
+        }:/run/current-system/sw/bin:/etc/profiles/per-user/%u/bin:%h/.nix-profile/bin"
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
+
+    install -Dm644 config.example.toml \
+      $out/share/doc/wayscriber/config.example.toml
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -38,7 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "ZoomIt-like screen annotation tool for Wayland compositors, written in Rust";
     homepage = "https://wayscriber.com";
-    changelog = "https://github.com/devmobasa/wayscriber/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/devmobasa/wayscriber/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       leiserfg
