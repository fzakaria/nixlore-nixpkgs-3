From: "Richard Wallace" <rwallace@thewallacepack.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] no longer need to patch reactive-banana, latest version has all the necessary instances
Date: Sat, 09 May 2015 06:18:07 +0000
Message-ID: <7772.patch.b5f2fd72205c@nixpkgs.nixlore.dev>
In-Reply-To: <7772@nixpkgs.nixlore.dev>
References: <7772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7772/commits/b5f2fd72205cdf8a20b1535736fea1ad75585526
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghcjs.nix         | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index e2a3739a496b..6fbb28d026ee 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -66,19 +66,6 @@ self: super: {
     '';
   });
 
-  reactive-banana = overrideCabal super.reactive-banana (drv: {
-    patchPhase = ''
-      cat >> src/Reactive/Banana/Switch.hs <<EOF
-      instance Functor (AnyMoment Identity) where
-        fmap = liftM
-
-      instance Applicative (AnyMoment Identity) where
-        pure = return
-        (<*>) = ap
-      EOF
-    '';
-  });
-
   transformers-compat = overrideCabal super.transformers-compat (drv: {
     configureFlags = [];
   });
