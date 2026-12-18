From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] sequoia-chameleon-gnupg: 0.13.1 -> 0.13.2
Date: Fri, 18 Dec 2026 23:03:40 +0000
Message-ID: <604439.patch.9b4fbdb89925@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/9b4fbdb89925ab90f2fac51b75bff28b47a95572
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg/-/compare/v0.13.1...v0.13.2
---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 3ac63cc8b917..d8ed0c5cae38 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -3,9 +3,10 @@
   rustPlatform,
   fetchFromGitLab,
   pkg-config,
+  capnproto,
   makeWrapper,
   nettle_3,
-  openssl,
+  aws-lc,
   sqlite,
   gnupg,
   execline,
@@ -15,27 +16,28 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sequoia-chameleon-gnupg";
-  version = "0.13.1";
+  version = "0.13.2";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-chameleon-gnupg";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K9aeWrqJGPx2RymCXWNdNUTXXtO4NNm6Rd3jz+YxEi0=";
+    hash = "sha256-+NZ6IVYcF+g65r883l5waTsuK1KeHJo4P66P3TTQ06s=";
   };
 
-  cargoHash = "sha256-d+Ew05pYpUepqsYLTcI3j2qcplXn2hDACyzXXDx6hNg=";
+  cargoHash = "sha256-yoZExW2gulDFB6oc5rFizeYXXcVwrQbGlAgE2FdJlUA=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
     pkg-config
+    capnproto
     makeWrapper
     installShellFiles
   ];
 
   buildInputs = [
     nettle_3
-    openssl
+    aws-lc
     sqlite
   ];
 
