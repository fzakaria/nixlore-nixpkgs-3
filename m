From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] alvr: fix build with rust 1.100 and clang 23
Date: Fri, 18 Dec 2026 23:02:37 +0000
Message-ID: <604439.patch.bd3ebc7011fb@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/bd3ebc7011fb1853935f2ae6a26942658c8d6d8f
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/al/alvr/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index c120e7a17394..7d5c673b7ae6 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -43,6 +43,13 @@
   xvidcore,
   zstd,
 }:
+let
+  bindgenClang22Patch = fetchpatch {
+    url = "https://github.com/rust-lang/rust-bindgen/commit/2426dd68cd12e0ac022bca18efb9c7d0acd27e12.patch";
+    includes = [ "bindgen/clang.rs" ];
+    hash = "sha256-PGESxnE2UrnQT8byYxU83+FlghsZJMUz4aOpCuEG+IE=";
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alvr";
 
@@ -69,6 +76,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    # Fix build with rust ≥1.100, fixed in ashpd 0.8.2
+    substituteInPlace $cargoDepsCopy/*/ashpd-0.8.1/src/desktop/clipboard.rs \
+      --replace-fail 'self.0.call("SetSelection"' 'self.0.call::<()>("SetSelection"'
+
+    # Fix bindgen <0.72.1 with clang ≥22
+    for dir in $cargoDepsCopy/*/bindgen-*; do
+      patch -p2 -d "$dir" < ${bindgenClang22Patch}
+    done
+
+    # Cargo ≥1.100 nests the build directories one level deeper
+    substituteInPlace alvr/filesystem/src/lib.rs \
+      --replace-fail 'Path::new(env!("OUT_DIR"))' 'Path::new(env!("OUT_DIR")).parent().unwrap()'
+    substituteInPlace alvr/vrcompositor_wrapper/build.rs \
+      --replace-fail '../../..' '../../../..'
+  '';
+
   env = {
     NIX_CFLAGS_COMPILE = toString [
       "-lbrotlicommon"
