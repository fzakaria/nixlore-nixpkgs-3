From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gpu-screen-recorder-ui: 2.0.3 -> 2.0.4
Date: Tue, 22 Dec 2026 23:59:46 +0000
Message-ID: <606212.patch.1e63a6b9577c@nixpkgs.nixlore.dev>
In-Reply-To: <606212@nixpkgs.nixlore.dev>
References: <606212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606212/commits/1e63a6b9577c65801b8769fcd322b29c3d41b7d4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.dec05eba.com/gpu-screen-recorder-ui/log/?h=2.0.4&qt=range&q=2.0.3..2.0.4
Diff: https://git.dec05eba.com/gpu-screen-recorder-ui/diff/?id=2.0.4&id2=2.0.3
---
 pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
index db7a971bd510..9ae4e672dc57 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
@@ -9,7 +9,9 @@
   gpu-screen-recorder,
   gpu-screen-recorder-notification,
   gsettings-desktop-schemas,
+  hwdata,
   libcap,
+  libdecor,
   libdrm,
   libglvnd,
   libpulseaudio,
@@ -32,12 +34,13 @@
   pkg-config,
   wayland,
   wayland-scanner,
+  xdg-utils,
   wrapperDir ? "/run/wrappers/bin",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-ui";
-  version = "2.0.3";
+  version = "2.0.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -45,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
     tag = finalAttrs.version;
-    hash = "sha256-O9NOBXfyZAZbg+80Iqfl1NGxNt5D/AC29CQVCsCpPww=";
+    hash = "sha256-YOzEkHt+to5WJyoAlVBMhnCKozZTD7BHNiQ73/ctvFw=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -76,12 +79,14 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     pango
     libcap
+    libdecor
     gsettings-desktop-schemas
     gpu-screen-recorder.ffmpeg
     libva
   ];
 
   mesonBuildType = "release";
+
   mesonFlags = [
     # must be handled in the nixos module as extra file permissions are stripped in the nix store
     (lib.mesonBool "capabilities" false)
@@ -96,11 +101,13 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       wrapProgram "$out/bin/gsr-ui" \
         --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
+        --suffix XDG_DATA_DIRS : "${hwdata}/share" \
         --prefix PATH : "${wrapperDir}" \
         --suffix PATH : "${
           lib.makeBinPath [
             gpu-screen-recorder-wrapped
             gpu-screen-recorder-notification
+            xdg-utils
           ]
         }"
     '';
