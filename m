From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sequoia-chameleon-gnupg: use finalAttrs
Date: Sun, 27 Dec 2026 03:14:08 +0000
Message-ID: <607874.patch.f4c14138d5bb@nixpkgs.nixlore.dev>
In-Reply-To: <607874@nixpkgs.nixlore.dev>
References: <607874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607874/commits/f4c14138d5bb9d7ed9bd64c1439bbd9b9eeb72c5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 368049f23c04aa2f04769dd5c82553a6008ab5ea)
---
 .../by-name/se/sequoia-chameleon-gnupg/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 2da83ae10d6b..415feafc741f 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -13,14 +13,14 @@
   installShellFiles,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sequoia-chameleon-gnupg";
   version = "0.13.1";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-chameleon-gnupg";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-K9aeWrqJGPx2RymCXWNdNUTXXtO4NNm6Rd3jz+YxEi0=";
   };
 
@@ -60,11 +60,11 @@ rustPlatform.buildRustPackage rec {
     ln -s gpg $out/bin/gpg2
     ln -s ${lib.getExe' gnupg "gpg"} $out/bin/gpg-g10code
 
-    installManPage ${env.ASSET_OUT_DIR}/man-pages/*.1
+    installManPage ${finalAttrs.env.ASSET_OUT_DIR}/man-pages/*.1
     installShellCompletion --cmd gpg-sq \
-      --bash ${env.ASSET_OUT_DIR}/shell-completions/gpg-sq.bash \
-      --zsh ${env.ASSET_OUT_DIR}/shell-completions/_gpg-sq \
-      --fish ${env.ASSET_OUT_DIR}/shell-completions/gpg-sq.fish
+      --bash ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/gpg-sq.bash \
+      --zsh ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/_gpg-sq \
+      --fish ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/gpg-sq.fish
   '';
 
   # gpgconf: error creating socket directory
@@ -77,4 +77,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ nickcao ];
     mainProgram = "gpg-sq";
   };
-}
+})
