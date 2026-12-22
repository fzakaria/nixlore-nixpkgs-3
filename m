From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsloth-desktop: 0.1.933-beta -> 0.1.940-beta
Date: Tue, 22 Dec 2026 10:35:53 +0000
Message-ID: <605941.patch.0167ed93ae55@nixpkgs.nixlore.dev>
In-Reply-To: <605941@nixpkgs.nixlore.dev>
References: <605941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605941/commits/0167ed93ae556d2d32440944cf00c8f9e730298f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222103553.5rCuA35rruzWV7QdVlVsd-2kYdTuucliv3H9QfXJPWY@z>

---
 pkgs/by-name/un/unsloth-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unsloth-desktop/package.nix b/pkgs/by-name/un/unsloth-desktop/package.nix
index 5a30523b518b..e35c81b6a040 100644
--- a/pkgs/by-name/un/unsloth-desktop/package.nix
+++ b/pkgs/by-name/un/unsloth-desktop/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "0.1.933-beta";
+  version = "0.1.940-beta";
 
   unsloth-desktop-unwrapped = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "unsloth-desktop-unwrapped";
@@ -34,19 +34,19 @@ let
       owner = "unslothai";
       repo = "unsloth";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-ipSm1pO/hSJ1FtLbvba7cg2oCh1ca23osqWVLCSmv4w=";
+      hash = "sha256-LiTE4EDJ3vsElF1WD+gJ6v6TwXcfDZzcw4CtBvfoTrM=";
     };
 
     cargoRoot = "studio/src-tauri";
     buildAndTestSubdir = finalAttrs.cargoRoot;
-    cargoHash = "sha256-qC83oYU0LZuNaCvEnqL+g+lz/ZhWRhn3rmFYidyVs8A=";
+    cargoHash = "sha256-f5xXGEFxq4YHzyR7y4rPqTcm9HHFoAN7fHmaHqTRuIs=";
 
     npmRoot = "studio/frontend";
     npmDeps = fetchNpmDeps {
       name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
       inherit (finalAttrs) src;
       sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-      hash = "sha256-if/lxGbYglDZZFG35A41Zb7tF3pTXi/LWrWlcnyxuZI=";
+      hash = "sha256-O9cFEcIcKLS/mJRD6MX3EXyucc7BQWRbaExEbI629+E=";
     };
 
     cargoBuildFlags = [
