From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] haskell-ip: drop obsolete override
Date: Sun, 11 Aug 2019 08:25:16 +0000
Message-ID: <66468.patch.bfb9f6642719@nixpkgs.nixlore.dev>
In-Reply-To: <66468@nixpkgs.nixlore.dev>
References: <66468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66468/commits/bfb9f66427192b860c53e0323f04ab9d8046472e
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 61f6217804b9..ddde34fd42a0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1289,7 +1289,4 @@ self: super: {
   # Test suite won't link for no apparent reason.
   constraints-deriving = dontCheck super.constraints-deriving;
 
-  # The old LTS-13.x version does not compile.
-  ip = self.ip_1_5_1;
-
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
