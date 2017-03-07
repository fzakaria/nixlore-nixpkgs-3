From: "Leon Isenberg" <leon.isenberg@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: ghcjs packages: fix ghcjs-dom-jsffi with newer Cabal
Date: Tue, 07 Mar 2017 20:36:58 +0000
Message-ID: <23615.patch.07905c8f93b4@nixpkgs.nixlore.dev>
In-Reply-To: <23615@nixpkgs.nixlore.dev>
References: <23615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23615/commits/07905c8f93b444acd231adf9559dc55b2dc6fc73
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghcjs.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index e4a4f74907a8..bea914354de0 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -126,7 +126,8 @@ self: super:
   });
 
   ghcjs-dom-jsffi = overrideCabal super.ghcjs-dom-jsffi (drv: {
-    libraryHaskellDepends = [ self.ghcjs-base self.text ];
+    setupHaskellDepends = (drv.setupHaskellDepends or []) ++ [ self.Cabal_1_24_2_0 ];
+    libraryHaskellDepends = (drv.libraryHaskellDepends or []) ++ [ self.ghcjs-base self.text ];
     isLibrary = true;
   });
 
