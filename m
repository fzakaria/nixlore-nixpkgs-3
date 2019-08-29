From: "Vaibhav Sagar" <vaibhav.sagar@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] haskell.packages.ghc881.yaml: fix build
Date: Thu, 29 Aug 2019 17:05:21 +0000
Message-ID: <67709.patch.8414237337d9@nixpkgs.nixlore.dev>
In-Reply-To: <67709@nixpkgs.nixlore.dev>
References: <67709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67709/commits/8414237337d9d5d18f00bfc446cc877b7e3703f6
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
index 23390518b680..241cc49a145d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
@@ -159,4 +159,5 @@ self: super: {
       cp -v ${pkgs.fetchurl {url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/memory-0.14.18.cabal"; sha256 = "1325wny0irnq51rz0f4xgkvm01p6n4z5jid2jgpkhjac8a2sdgwl";}} memory.cabal
     '';
   });
+  yaml = self.yaml_0_11_1_2;
 }
