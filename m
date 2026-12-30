From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: 26.04 -> 26.12
Date: Wed, 30 Dec 2026 11:22:49 +0000
Message-ID: <609396.patch.3550713d117c@nixpkgs.nixlore.dev>
In-Reply-To: <609396@nixpkgs.nixlore.dev>
References: <609396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609396/commits/3550713d117c703ecf7fa3f2c7fe33f7d5d7a8fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/niri-wm/niri/compare/v26.04...v26.12

Changelog: https://github.com/niri-wm/niri/releases/tag/v26.12
(cherry picked from commit 8809e7abd392550f727eb85cc8229151dffe929e)
---
 pkgs/by-name/ni/niri/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index d75fc064115c..6970d55059af 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -4,7 +4,8 @@
   eudev,
   fetchFromGitHub,
   installShellFiles,
-  libdisplay-info_0_3,
+  copyDesktopItems,
+  libdisplay-info,
   libglvnd,
   libinput,
   libxkbcommon,
@@ -27,13 +28,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "niri";
-  version = "26.04";
+  version = "26.12";
 
   src = fetchFromGitHub {
     owner = "niri-wm";
     repo = "niri";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ehSMsSpE+0k8r+2Vseu8kangsYxToZv3vinynsDp9zs=";
+    hash = "sha256-wEZbbqNJKD1faBXwjys5UPa6My0rahSmk6VC/nAy2A0=";
   };
 
   outputs = [
@@ -44,19 +45,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     patchShebangs resources/niri-session
     substituteInPlace resources/niri.service \
-      --replace-fail 'niri' "$out/bin/niri"
+      --replace-fail 'ExecStart=niri' "ExecStart=$out/bin/niri"
   '';
 
-  cargoHash = "sha256-gfnalA3qI3a9h3PvsxgQLCrzapfjLLkxhTMJpwRh+ro=";
+  cargoHash = "sha256-GlP/o9r1b2xsgH7Op26+zRV5KLZIFfyKJ64Tbe/GRT0=";
 
   nativeBuildInputs = [
     installShellFiles
+    copyDesktopItems
     pkg-config
     rustPlatform.bindgenHook
   ];
 
   buildInputs = [
-    libdisplay-info_0_3
+    libdisplay-info
     libglvnd # For libEGL
     libinput
     libxkbcommon
@@ -77,11 +79,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ++ lib.optional withSystemd "systemd";
   buildNoDefaultFeatures = true;
 
+  desktopItems = [ "${finalAttrs.src}/resources/rs.bxt.niri.desktop" ];
+
   postInstall = ''
     install -Dm0644 README.md resources/default-config.kdl -t $doc/share/doc/niri
     mv docs/wiki $doc/share/doc/niri/wiki
 
     install -Dm0644 resources/niri.desktop -t $out/share/wayland-sessions
+    install -Dm0644 resources/niri.png -t $out/share/icons/hicolor/256x256/apps
+    install -Dm0644 resources/niri.svg -t $out/share/icons/hicolor/scalable/apps
   ''
   + lib.optionalString withDbus ''
     install -Dm0644 resources/niri-portals.conf -t $out/share/xdg-desktop-portal
