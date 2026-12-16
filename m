From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 1.32.0 -> 1.33.0
Date: Wed, 16 Dec 2026 18:22:17 +0000
Message-ID: <603323.patch.9d29d7daeb59@nixpkgs.nixlore.dev>
In-Reply-To: <603323@nixpkgs.nixlore.dev>
References: <603323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603323/commits/9d29d7daeb593ffba229a78457c68086d9c005ae
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 8757b3216ebb..a9a2499a32d5 100644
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
 
   postPatch =
@@ -139,6 +139,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
           '$CARGO_ABOUT_VERSION' \
           '${cargo-about.version}'
     ''
+    # gpui_apple reads shader types from its sibling gpui crate, which is versioned after vendoring.
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      gpuiDir=$(basename "$cargoDepsCopy"/*/gpui-[0-9]*)
+      substituteInPlace "$cargoDepsCopy"/*/gpui_apple-*/build.rs \
+        --replace-fail '../gpui' "../$gpuiDir"
+    ''
     # Link directly to the runtime output to avoid retaining livekit-libwebrtc.dev in RUNPATH.
     # webrtc-sys expects glib headers to be in the sysroot, so we have to point it in the right direction
     + lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -154,7 +160,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
     '';
 
-  cargoHash = "sha256-hUQpODR8jx4zdh/ThjywGYwnkZ229TNIpuXRwuIRNwU=";
+  cargoHash = "sha256-RX4r3PquHxSF7DiXTyKcz2YNpfAYG8CZ2OIl6PKe/Mg=";
 
   __structuredAttrs = true;
 
@@ -262,14 +268,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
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
