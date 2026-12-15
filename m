From: "Vladyslav M." <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] broot: drop libgit2, zlib and pkg-config
Date: Tue, 15 Dec 2026 09:21:07 +0000
Message-ID: <602704.patch.756789daf506@nixpkgs.nixlore.dev>
In-Reply-To: <602704@nixpkgs.nixlore.dev>
References: <602704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602704/commits/756789daf50659323fa3ab2de5beab59c4a9048b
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
index 8d4ce1332e80..6ec6a212f203 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -5,9 +5,6 @@
   fetchFromGitHub,
   installShellFiles,
   makeBinaryWrapper,
-  pkg-config,
-  libgit2,
-  zlib,
   writableTmpDirAsHomeHook,
   buildPackages,
   versionCheckHook,
@@ -31,11 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
     makeBinaryWrapper
-    pkg-config
   ];
 
-  buildInputs = [ libgit2 ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ zlib ];
-
   buildFeatures = lib.optionals withClipboard [ "clipboard" ];
 
   postPatch = ''
