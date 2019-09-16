From: "Luc Tielen" <luc.tielen@kabisa.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] haskell.packages.ghc881.alex: apply temporary patch for ghc881
Date: Mon, 16 Sep 2019 19:23:04 +0000
Message-ID: <68935.patch.480db98b6c86@nixpkgs.nixlore.dev>
In-Reply-To: <68935@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935/commits/480db98b6c860d3d8137fae8e7388d2b3a026394
X-GitHub-Login: luc-tielen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  2 +-
 .../patches/alex-3.2.4-ghc8.8.x.patch         | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c4cca42309db..88557fba1626 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1005,7 +1005,7 @@ self: super: {
   spdx = dontCheck super.spdx;
 
   # The test suite does not know how to find the 'alex' binary.
-  alex = overrideCabal super.alex (drv: {
+  alex = overrideCabal (appendPatch super.alex ./patches/alex-3.2.4-ghc8.8.x.patch) (drv: {
     testSystemDepends = (drv.testSystemDepends or []) ++ [pkgs.which];
     preCheck = ''export PATH="$PWD/dist/build/alex:$PATH"'';
   });
diff --git a/pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch b/pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch
new file mode 100644
index 000000000000..47efdfda860c
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/alex-3.2.4-ghc8.8.x.patch
@@ -0,0 +1,27 @@
+From deaae6eddef5186bfd0e42e2c3ced39e26afa4d6 Mon Sep 17 00:00:00 2001
+From: "Joseph C. Sible" <josephcsible@users.noreply.github.com>
+Date: Sat, 31 Aug 2019 21:19:37 -0400
+Subject: [PATCH] Remove fail from default_typeclass test
+
+This was added when we copied in StateT from MTL, but we don't actually
+use it. Since the MonadFail Proposal was finished in GHC 8.8.1, it now
+breaks compiling, so remove it.
+---
+ tests/default_typeclass.x | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/tests/default_typeclass.x b/tests/default_typeclass.x
+index fb06684..5491e28 100644
+--- a/tests/default_typeclass.x
++++ b/tests/default_typeclass.x
+@@ -285,7 +285,6 @@ instance (Monad m) => Monad (StateT s m) where
+     m >>= k  = StateT $ \s -> do
+         (a, s') <- runStateT m s
+         runStateT (k a) s'
+-    fail str = StateT $ \_ -> fail str
+ 
+ -- | Fetch the current value of the state within the monad.
+ get' :: (Monad m) => StateT s m s
+-- 
+2.16.1
+
