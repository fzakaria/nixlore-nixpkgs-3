From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 1.32.0 -> 1.33.0
Date: Wed, 16 Dec 2026 18:22:17 +0000
Message-ID: <603323.patch.3114a70df8c3@nixpkgs.nixlore.dev>
In-Reply-To: <603323@nixpkgs.nixlore.dev>
References: <603323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603323/commits/3114a70df8c3f777150023e4836fb102c29f147e
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 6a7303b88dbb..ab9523578c52 100644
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
@@ -139,7 +139,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'builder.include(&glib_path_config);' 'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
   '';
 
-  cargoHash = "sha256-hUQpODR8jx4zdh/ThjywGYwnkZ229TNIpuXRwuIRNwU=";
+  cargoHash = "sha256-RX4r3PquHxSF7DiXTyKcz2YNpfAYG8CZ2OIl6PKe/Mg=";
 
   __structuredAttrs = true;
 
@@ -247,14 +247,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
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
