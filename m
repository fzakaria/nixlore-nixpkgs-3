From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/57] mp4v2: bind canExecute once
Date: Sat, 26 Dec 2026 21:42:25 +0000
Message-ID: <607782.patch.7a6a1f366c80@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/7a6a1f366c80ceb06913ec497114315c12204c9b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6eacc97c85f7d70c3a1c938ce225e14cd0bb6c9)
---
 pkgs/by-name/mp/mp4v2/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mp4v2/package.nix b/pkgs/by-name/mp/mp4v2/package.nix
index 0818819a6d06..bff5ba71fe7a 100644
--- a/pkgs/by-name/mp/mp4v2/package.nix
+++ b/pkgs/by-name/mp/mp4v2/package.nix
@@ -13,6 +13,7 @@
 }:
 let
   inherit (lib.lists) optional;
+  canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mp4v2";
@@ -43,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
     "lib"
   ]
-  ++ optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform) "man";
+  ++ optional canExecute "man";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -52,9 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
   ]
-  ++ optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform) help2man;
+  ++ optional canExecute help2man;
 
-  makeFlags = optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) "man1_MANS=";
+  makeFlags = optional (!canExecute) "man1_MANS=";
 
   enableParallelBuilding = true;
 
