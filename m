From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-cinnabar: 0.7.3 -> 0.7.5
Date: Tue, 15 Dec 2026 05:57:29 +0000
Message-ID: <602643.patch.050d95578fcf@nixpkgs.nixlore.dev>
In-Reply-To: <602643@nixpkgs.nixlore.dev>
References: <602643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602643/commits/050d95578fcf42b0ad6d3c293d7e037ed20db014
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://nixpkgs-update-logs.nixos.org/git-cinnabar/2026-12-13.log
Changelog: https://github.com/glandium/git-cinnabar/releases/tag/0.7.5
Diff: https://github.com/glandium/git-cinnabar/compare/0.7.3...0.7.5

Assisted-by: Crush (copilot/gemini-4-neon)
---
 pkgs/by-name/gi/git-cinnabar/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-cinnabar/package.nix b/pkgs/by-name/gi/git-cinnabar/package.nix
index 9ed8b400561e..14b026fc2b89 100644
--- a/pkgs/by-name/gi/git-cinnabar/package.nix
+++ b/pkgs/by-name/gi/git-cinnabar/package.nix
@@ -9,17 +9,18 @@
   curl,
   zlib,
   zstd,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-cinnabar";
-  version = "0.7.3";
+  version = "0.7.5";
 
   src = fetchFromGitHub {
     owner = "glandium";
     repo = "git-cinnabar";
     tag = finalAttrs.version;
-    hash = "sha256-qE9LvOX2n+ylQry79CsmRCUzUEgwYZne3tbNDCoynzk=";
+    hash = "sha256-ZZJWP4MXmkA/tTACvPYwL8UDw/s14R/FYjBWZPzbCUE=";
     fetchSubmodules = true;
   };
 
@@ -38,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-IVizzc2dKZ83dz3KBMDDiaFNdnS40cS++k8AywyvakQ=";
+    hash = "sha256-Kg5bcvobsOQT8Fhe0hIM4WPCXsykoYAe0Nn/f1dlgcs=";
   };
 
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
@@ -58,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Git remote helper to interact with mercurial repositories";
     homepage = "https://github.com/glandium/git-cinnabar";
