From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] wine: use vulkan-loader even on Darwin
Date: Tue, 01 Dec 2026 15:42:22 +0000
Message-ID: <596152.patch.d1ad289690e8@nixpkgs.nixlore.dev>
In-Reply-To: <596152@nixpkgs.nixlore.dev>
References: <596152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596152/commits/d1ad289690e842529ae6dffaeed3b68ad6605086
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/base.nix     | 5 +----
 pkgs/applications/emulators/wine/default.nix  | 1 -
 pkgs/applications/emulators/wine/packages.nix | 1 -
 3 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index b8f431a6d792..dd0074af8361 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -21,7 +21,6 @@
   nixosTests,
   pnameSuffix ? "",
   patches,
-  moltenvk,
   buildScript ? null,
   configureFlags ? [ ],
   mainProgram ? "wine",
@@ -198,9 +197,7 @@ stdenv.mkDerivation (
         ++ lib.optional pulseaudioSupport pkgs.libpulseaudio
         ++ lib.optional (xineramaSupport && x11Support) pkgs.libxinerama
         ++ lib.optional udevSupport pkgs.udev
-        ++ lib.optional vulkanSupport (
-          if stdenv.hostPlatform.isDarwin then moltenvk else pkgs.vulkan-loader
-        )
+        ++ lib.optional vulkanSupport pkgs.vulkan-loader
         ++ lib.optional sdlSupport pkgs.SDL2
         ++ lib.optional usbSupport pkgs.libusb1
         ++ lib.optionals gstreamerSupport (
diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index 9dc379a7a06a..4c69464d4712 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -51,7 +51,6 @@ args@{
   x11Support ? false,
   ffmpegSupport ? false,
   embedInstallers ? false, # The Mono and Gecko MSI installers
-  moltenvk, # Allow users to override MoltenVK easily
   smartcardSupport ? false,
 }:
 
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 76f400144b3a..2c891a3c7328 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -6,7 +6,6 @@
   pkgsCross,
   callPackage,
   replaceVars,
-  moltenvk,
   src,
   pnameSuffix ? "",
   useStaging ? false,
