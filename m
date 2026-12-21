From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mepo: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:31:31 +0000
Message-ID: <605539.patch.816330441eb3@nixpkgs.nixlore.dev>
In-Reply-To: <605539@nixpkgs.nixlore.dev>
References: <605539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605539/commits/816330441eb3360664b6ef72cffc5ce51c2798c8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/me/mepo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/me/mepo/package.nix b/pkgs/by-name/me/mepo/package.nix
index d2fc9166a9ce..ba61ed75eda2 100644
--- a/pkgs/by-name/me/mepo/package.nix
+++ b/pkgs/by-name/me/mepo/package.nix
@@ -6,6 +6,7 @@
   SDL2_gfx,
   SDL2_image,
   SDL2_ttf,
+  bashNonInteractive,
   busybox,
   curl,
   geoclue2-with-demo-agent,
@@ -32,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1NE8lADvcxWGi01kxYW2tCOhnVee+T76ITvwSj6M5DM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     pkg-config
     zig_0_14
@@ -39,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of mepo_*.sh scripts
     curl
     SDL2
     SDL2_gfx
