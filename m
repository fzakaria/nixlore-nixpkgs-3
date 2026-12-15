From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neothesia: 0.4.0 -> 0.5.1
Date: Tue, 15 Dec 2026 11:19:10 +0000
Message-ID: <602727.patch.dbc7b2c4b36e@nixpkgs.nixlore.dev>
In-Reply-To: <602727@nixpkgs.nixlore.dev>
References: <602727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602727/commits/dbc7b2c4b36eb19254fb21990eedaa280b11611a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ne/neothesia/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index d3c7d5c97dd3..8409021ab071 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -2,7 +2,7 @@
   rustPlatform,
   fetchFromGitHub,
   lib,
-  ffmpeg_7,
+  ffmpeg,
   pkg-config,
   alsa-lib,
   wayland,
@@ -13,11 +13,10 @@
   libxi,
   libxcursor,
   libx11,
-  fetchpatch,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "neothesia";
-  version = "0.4.0";
+  version = "0.5.1";
 
   __structuredAttrs = true;
 
@@ -25,18 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "PolyMeilex";
     repo = "Neothesia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5DuyWuDJ08S12C3OWhC9mLhQvPCfWMdJCRUOWtKq/+k=";
+    hash = "sha256-h4znhxq4ctA13qiRUL2CTOL++9f826FDycpQTbvZHzs=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/PolyMeilex/Neothesia/commit/c450689134e5e767293ae9a4878a0396e585259b.patch";
-      hash = "sha256-A7GuaEHIfSFrvS1SCBWGCuh3rvb2gaaw8dQ970f6u2Y=";
-    })
-  ];
-
   buildInputs = [
-    ffmpeg_7
+    ffmpeg
     alsa-lib
   ];
 
@@ -46,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
-  cargoHash = "sha256-gX9DlgPgrM8KukX3auxbBKpJq7QG4+kRhHSUk3eQjAQ=";
+  cargoHash = "sha256-q539KLDem5Ksv5Zo+l6dLYkkQ84EK6W2OmllZxU5f+s=";
 
   cargoBuildFlags = [
     "--package=neothesia"
