From: "Vladyslav M." <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] broot: drop libgit2, zlib and pkg-config
Date: Tue, 15 Dec 2026 09:21:07 +0000
Message-ID: <602704.patch.5d7f3eb0b2bb@nixpkgs.nixlore.dev>
In-Reply-To: <602704@nixpkgs.nixlore.dev>
References: <602704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602704/commits/5d7f3eb0b2bbf8fd2f40f97ba146c2ffadd16b14
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broot switched from git2 to gix and no longer links any native
library
---
 pkgs/by-name/br/broot/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index 597c9acd5a08..358fa717afa1 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -5,9 +5,6 @@
   fetchFromGitHub,
   installShellFiles,
   makeBinaryWrapper,
-  pkg-config,
-  libgit2,
-  zlib,
   buildPackages,
   versionCheckHook,
   nix-update-script,
@@ -30,11 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
     makeBinaryWrapper
-    pkg-config
   ];
 
-  buildInputs = [ libgit2 ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ zlib ];
-
   buildFeatures = lib.optionals withClipboard [ "clipboard" ];
 
   postPatch = ''
