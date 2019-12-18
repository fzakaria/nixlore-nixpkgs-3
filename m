From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP: Fix hie-bios test suite
Date: Wed, 18 Dec 2019 13:10:34 +0000
Message-ID: <75869.patch.963e138ecd50@nixpkgs.nixlore.dev>
In-Reply-To: <75869@nixpkgs.nixlore.dev>
References: <75869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75869/commits/963e138ecd506db5bd735e4c472740839b1a4820
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 90030c0c8d1a..c2d115862b61 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1327,4 +1327,9 @@ self: super: {
   haskell-lsp_0_18_0_0 = super.haskell-lsp_0_18_0_0.override { haskell-lsp-types = self.haskell-lsp-types_0_18_0_0; };
   lsp-test_0_8_2_0 = (dontCheck super.lsp-test_0_8_2_0).override { haskell-lsp = self.haskell-lsp_0_18_0_0; };
 
+  # test suite needs cabal and stack executables
+  hie-bios = addTestDepends super.hie-bios [
+    pkgs.stack
+    pkgs.cabal-install
+  ];
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
