From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/44] Revert "[ghc] Drop targetPlatform == hostPlatform assert"
Date: Sat, 17 Mar 2018 15:41:52 +0000
Message-ID: <37254.patch.84017d054e5f@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/84017d054e5f657c4f666976dee8e4baf13886c6
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4dac9189b82fefe0176df9b8bc98f549474e1136.
---
 pkgs/development/compilers/ghc/8.2.1-binary.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/8.2.1-binary.nix b/pkgs/development/compilers/ghc/8.2.1-binary.nix
index d912fcf0096f..c88d2a8685a6 100644
--- a/pkgs/development/compilers/ghc/8.2.1-binary.nix
+++ b/pkgs/development/compilers/ghc/8.2.1-binary.nix
@@ -4,7 +4,7 @@
 }:
 
 # Prebuilt only does native
-# assert stdenv.targetPlatform == stdenv.hostPlatform;
+assert stdenv.targetPlatform == stdenv.hostPlatform;
 
 let
   libPath = stdenv.lib.makeLibraryPath ([
