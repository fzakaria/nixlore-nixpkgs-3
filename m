From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wine: Fix some cross scenarios maybe
Date: Fri, 18 Oct 2024 12:21:17 +0000
Message-ID: <349524.patch.bf01fa8a97b8@nixpkgs.nixlore.dev>
In-Reply-To: <349524@nixpkgs.nixlore.dev>
References: <349524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349524/commits/bf01fa8a97b845ab0ca9970445df5990364cf266
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/base.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index ad2cf5e04c66..ea6a91f4744e 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  pkgsBuildHost,
   lib,
   buildPackages,
   pkgArches,
@@ -285,6 +286,7 @@ stdenv.mkDerivation (
 
     configureFlags =
       prevConfigFlags
+      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--with-wine-tools=${lib.getOutput "tools" pkgsBuildHost.wine64Packages.minimal}"
       ++ lib.optionals waylandSupport [ "--with-wayland" ]
       ++ lib.optionals vulkanSupport [ "--with-vulkan" ]
       ++ lib.optionals ((stdenv.hostPlatform.isDarwin && !xineramaSupport) || !x11Support) [
