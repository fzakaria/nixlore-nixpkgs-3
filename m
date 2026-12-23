From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lact: 0.10.1 -> 0.10.2
Date: Wed, 23 Dec 2026 19:21:34 +0000
Message-ID: <606584.patch.22910043e836@nixpkgs.nixlore.dev>
In-Reply-To: <606584@nixpkgs.nixlore.dev>
References: <606584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606584/commits/22910043e836496218287661c73c341e3b3fb6ed
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ilya-zlobintsev/LACT/compare/v0.10.1...v0.10.2

Changelog: https://github.com/ilya-zlobintsev/LACT/releases/tag/v0.10.2
---
 pkgs/by-name/la/lact/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 361bfb9a5f2d..840fb9467c4e 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -5,12 +5,13 @@
   fetchFromGitHub,
   pkg-config,
   wrapGAppsHook4,
+  adwaita-icon-theme,
   bashNonInteractive,
   clinfo,
   gdk-pixbuf,
   gtk4,
   libadwaita,
-  libdisplay-info_0_3,
+  libdisplay-info,
   libdrm,
   ocl-icd,
   vulkan-loader,
@@ -26,20 +27,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lact";
-  version = "0.10.1";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "ilya-zlobintsev";
     repo = "LACT";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7IPOGWOiiuzj03HikJggxHMzrJxWXK9ZtHT6pGbuGM0=";
+    hash = "sha256-mxW/20fgPf7mNevztbLpr/y6uvw34LKk3xEfVvSA+oo=";
 
     postCheckout = ''
       git -C "$out" rev-parse HEAD > "$out/COMMIT"
     '';
   };
 
-  cargoHash = "sha256-KKMWUoJ3QJxwdRm65pj5VyhX9WLe5up1OxFYhmRsgZc=";
+  cargoHash = "sha256-vsHSqsqnWwPcRjg+RWfXGHP+DXve8xvKkA6CeHeGIww=";
 
   nativeBuildInputs = [
     pkg-config
@@ -52,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gdk-pixbuf
     gtk4
     libadwaita
-    libdisplay-info_0_3
+    libdisplay-info
     libdrm
     ocl-icd
     vulkan-loader
@@ -124,6 +125,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix PATH : "${lib.makeBinPath [ vulkan-tools ]}"
+      --prefix XDG_DATA_DIRS : "${adwaita-icon-theme}/share"
     )
   '';
 
