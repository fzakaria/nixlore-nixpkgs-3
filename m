From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] doomretro: install desktop entry
Date: Sat, 19 Dec 2026 14:19:36 +0000
Message-ID: <604678.patch.0fc2632991c5@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/0fc2632991c5e1ccec95a35fc885444054b3840e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/do/doomretro/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/do/doomretro/package.nix b/pkgs/by-name/do/doomretro/package.nix
index 13f3b195c986..aeec5a4f35b2 100644
--- a/pkgs/by-name/do/doomretro/package.nix
+++ b/pkgs/by-name/do/doomretro/package.nix
@@ -4,6 +4,7 @@
   SDL2_image,
   SDL2_mixer,
   cmake,
+  icoutils,
   fetchFromGitHub,
   pkg-config,
   stdenv,
@@ -22,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    icoutils
     pkg-config
   ];
 
@@ -33,6 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  postInstall = ''
+    install -Dm644 ../res/doomretro.desktop -t $out/share/applications
+    # `icotool` fails if a size filter skips the PNG-compressed 256x256 icon
+    icotool --extract ../res/doomretro.ico
+    for size in 16 32 48 256; do
+      install -Dm644 doomretro_*_''${size}x''${size}x32.png \
+        $out/share/icons/hicolor/''${size}x$size/apps/doomretro.png
+    done
+  '';
+
   meta = {
     homepage = "https://www.doomretro.com/";
     description = "Classic, refined DOOM source port";
