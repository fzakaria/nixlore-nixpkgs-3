From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 1.32.0 -> 1.33.0
Date: Wed, 16 Dec 2026 18:22:17 +0000
Message-ID: <603323.patch.1ccee82606ec@nixpkgs.nixlore.dev>
In-Reply-To: <603323@nixpkgs.nixlore.dev>
References: <603323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603323/commits/1ccee82606ecc8bbb94597d99014ceb03dd7b0c7
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 6a7303b88dbb..2411f1535c9e 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -103,7 +103,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "1.32.0";
+  version = "1.33.0";
 
   outputs = [
     "out"
@@ -116,7 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qE0c3XmFmE1HZdWqkMZG3AYCSdBaevOcGfd5xtK7lx4=";
+    hash = "sha256-/bZjcpmOZG18KfIeGY0tcJ1RBvnbWj3vofp3HKMAEQA=";
   };
 
   postPatch = ''
@@ -132,6 +132,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace script/generate-licenses \
       --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
   ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # gpui_apple reads shader types from its sibling gpui crate, which is versioned after vendoring.
+    gpuiDir=$(basename "$cargoDepsCopy"/*/gpui-[0-9]*)
+    substituteInPlace "$cargoDepsCopy"/*/gpui_apple-*/build.rs \
+      --replace-fail '../gpui' "../$gpuiDir"
+  ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     # webrtc-sys expects glib headers to be in the sysroot, so we have to point it in the right direction
     substituteInPlace $cargoDepsCopy/*/webrtc-sys-*/build.rs \
@@ -139,7 +145,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'builder.include(&glib_path_config);' 'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
   '';
 
-  cargoHash = "sha256-hUQpODR8jx4zdh/ThjywGYwnkZ229TNIpuXRwuIRNwU=";
+  cargoHash = "sha256-RX4r3PquHxSF7DiXTyKcz2YNpfAYG8CZ2OIl6PKe/Mg=";
 
   __structuredAttrs = true;
 
@@ -247,14 +253,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   useNextest = true;
 
-  checkFlags = [
-    # GPUI debug selectors are disabled in release builds, so this UI test
-    # cannot look up the footer's bounds.
-    # https://github.com/zed-industries/zed/issues/65611
-    "--skip"
-    "watcher_debug::tests::tabs_separate_rows_and_keep_footer_visible"
-  ];
-
   remoteServerExecutableName = "zed-remote-server-${channel}-${finalAttrs.version}+${channel}";
   installPhase = ''
     runHook preInstall
