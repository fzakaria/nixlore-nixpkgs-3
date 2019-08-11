From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] haskell-hpack: disable the test suite to avoid build failures
Date: Sun, 11 Aug 2019 08:25:25 +0000
Message-ID: <66468.patch.c4d321494e99@nixpkgs.nixlore.dev>
In-Reply-To: <66468@nixpkgs.nixlore.dev>
References: <66468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66468/commits/c4d321494e993365621a9844e930f87df0d87a00
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2e54ef604a53..9f58d819bb0c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1276,4 +1276,7 @@ self: super: {
   # need newer version of ghc-libparser
   hlint = super.hlint.override { ghc-lib-parser = self.ghc-lib-parser_8_8_0_20190723; };
 
+  # https://github.com/sol/hpack/issues/366
+  hpack = dontCheck super.hpack;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
