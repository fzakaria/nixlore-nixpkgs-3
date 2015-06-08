From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs.haskellPackages.gitit: unmark as broken
Date: Mon, 08 Jun 2015 22:16:35 +0000
Message-ID: <8238.patch.a1b680a56da8@nixpkgs.nixlore.dev>
In-Reply-To: <8238@nixpkgs.nixlore.dev>
References: <8238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8238/commits/a1b680a56da89c50efa32b615493eb3c45364701
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d42c05fad286..6fb90f713b3a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -851,9 +851,6 @@ self: super: {
   # https://github.com/DanielG/cabal-helper/issues/2
   cabal-helper = overrideCabal super.cabal-helper (drv: { preCheck = "export HOME=$TMPDIR"; });
 
-  # https://github.com/jgm/gitit/issues/494
-  gitit = markBroken super.gitit;
-
   # https://github.com/ekmett/comonad/issues/25
   comonad = dontCheck super.comonad;
 
