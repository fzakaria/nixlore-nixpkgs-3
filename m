From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sequoia-chameleon-gnupg: 0.13.1 -> 0.13.2
Date: Sun, 27 Dec 2026 03:14:09 +0000
Message-ID: <607874.patch.8fa6148f490e@nixpkgs.nixlore.dev>
In-Reply-To: <607874@nixpkgs.nixlore.dev>
References: <607874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607874/commits/8fa6148f490e1d7cb94ad0bbdbf95f87e6779d55
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg/-/compare/v0.13.1...v0.13.2
(cherry picked from commit 488b330ce10282d2662d21cfacf3d01dbf704f88)
---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 415feafc741f..b7b02b7e942c 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -3,9 +3,10 @@
   rustPlatform,
   fetchFromGitLab,
   pkg-config,
+  capnproto,
   makeWrapper,
   nettle,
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
     nettle
-    openssl
+    aws-lc
     sqlite
   ];
 
