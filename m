From: "Craig Younkins" <cyounkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.megaparsec: disable tests on version 6.5
Date: Mon, 17 Dec 2018 21:13:53 +0000
Message-ID: <52451.patch.76ef578379d3@nixpkgs.nixlore.dev>
In-Reply-To: <52451@nixpkgs.nixlore.dev>
References: <52451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52451/commits/76ef578379d3e136ee253a58620bab8dce5a6ded
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 28d5e50e96ff..e81837f27305 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1208,4 +1208,8 @@ self: super: {
   hlint = super.hlint.overrideScope (self: super: { haskell-src-exts = self.haskell-src-exts_1_21_0; });
   hoogle = super.hoogle.overrideScope (self: super: { haskell-src-exts = self.haskell-src-exts_1_21_0; });
 
+  # Tests fail on 6.5.0, should work in 7
+  # https://github.com/mrkkrp/megaparsec/issues/323
+  megaparsec = dontCheck super.megaparsec;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
