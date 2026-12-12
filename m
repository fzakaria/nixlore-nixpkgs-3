From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniupnpc: 2.3.3 -> 2.3.5
Date: Sat, 12 Dec 2026 04:54:42 +0000
Message-ID: <601164.patch.ee1749a53fe1@nixpkgs.nixlore.dev>
In-Reply-To: <601164@nixpkgs.nixlore.dev>
References: <601164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601164/commits/ee1749a53fe12ef608a327bd95478016b04868a5
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/mi/miniupnpc/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpc/package.nix b/pkgs/by-name/mi/miniupnpc/package.nix
index 3a76e65a1bde..d1c6b5f715ac 100644
--- a/pkgs/by-name/mi/miniupnpc/package.nix
+++ b/pkgs/by-name/mi/miniupnpc/package.nix
@@ -11,27 +11,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miniupnpc";
-  version = "2.3.3";
+  version = "2.3.5";
 
   src = fetchFromGitHub {
     owner = "miniupnp";
     repo = "miniupnp";
     tag = "miniupnpc_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-8EWchUppW4H2kEUCGBXIk1meARJj2usKKO5gFYPoW3s=";
+    hash = "sha256-GbxRlYguf79AE1unfgPLGAXOgRbjL9h9h7rghyoBKc8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/miniupnpc";
 
-  patches = [
-    # fix missing include
-    # remove on next release
-    (fetchpatch {
-      url = "https://github.com/miniupnp/miniupnp/commit/e263ab6f56c382e10fed31347ec68095d691a0e8.patch";
-      hash = "sha256-PHqjruFOcsGT3rdFS/GD3wEvalCmoRY4BtIKFxCjKDw=";
-      stripLen = 1;
-    })
-  ];
-
   strictDeps = true;
   __structuredAttrs = true;
 
