From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] micronaut: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:06:45 +0000
Message-ID: <605557.patch.55b580230cd8@nixpkgs.nixlore.dev>
In-Reply-To: <605557@nixpkgs.nixlore.dev>
References: <605557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605557/commits/55b580230cd8d317c793aac71cfdd9279be4d0f8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/mi/micronaut/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mi/micronaut/package.nix b/pkgs/by-name/mi/micronaut/package.nix
index 9c7f1a068ad5..38a9131889df 100644
--- a/pkgs/by-name/mi/micronaut/package.nix
+++ b/pkgs/by-name/mi/micronaut/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
   jdk25,
   makeWrapper,
   installShellFiles,
@@ -16,11 +17,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Dkaevauxol3Xi6gPXQrGzzD5I8N5wJwhlxeMPGpr7TQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
+  # Shebang of mn
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
     rm bin/mn.bat
