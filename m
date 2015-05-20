From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellngPackages.lens-action: added missing Type module.
Date: Wed, 20 May 2015 07:54:07 +0000
Message-ID: <7911.patch.b97cccf456fa@nixpkgs.nixlore.dev>
In-Reply-To: <7911@nixpkgs.nixlore.dev>
References: <7911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7911/commits/b97cccf456fa0cbcc98cf80de295319fde52faf7
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |   2 +
 .../haskell-modules/lens-action.patch         | 102 ++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/lens-action.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a7b72fa7f9a0..336e913039cb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -830,4 +830,6 @@ self: super: {
   # https://github.com/kolmodin/binary/issues/74
   binary_0_7_4_0 = dontCheck super.binary_0_7_4_0;
 
+  # https://github.com/ekmett/lens-action/issues/5
+  lens-action = appendPatch super.lens-action ./lens-action.patch;
 }
diff --git a/pkgs/development/haskell-modules/lens-action.patch b/pkgs/development/haskell-modules/lens-action.patch
new file mode 100644
index 000000000000..d855040708d9
--- /dev/null
+++ b/pkgs/development/haskell-modules/lens-action.patch
@@ -0,0 +1,102 @@
+diff -Naur lens-action-0.2/lens-action.cabal lens-action-0.2-patched/lens-action.cabal
+--- lens-action-0.2/lens-action.cabal	2015-05-20 07:44:50.723780080 +0000
++++ lens-action-0.2-patched/lens-action.cabal	2015-05-20 07:50:55.223798460 +0000
+@@ -49,6 +49,7 @@
+     Control.Lens.Action
+     Control.Lens.Action.Internal
+     Control.Lens.Action.Reified
++    Control.Lens.Action.Type
+ 
+   cpp-options: -traditional
+ 
+diff -Naur lens-action-0.2/src/Control/Lens/Action/Type.hs lens-action-0.2-patched/src/Control/Lens/Action/Type.hs
+--- lens-action-0.2/src/Control/Lens/Action/Type.hs	1970-01-01 00:00:00.000000000 +0000
++++ lens-action-0.2-patched/src/Control/Lens/Action/Type.hs	2015-05-20 07:50:44.877684466 +0000
+@@ -0,0 +1,87 @@
++{-# LANGUAGE CPP #-}
++{-# LANGUAGE Rank2Types #-}
++{-# LANGUAGE FlexibleContexts #-}
++{-# LANGUAGE MultiParamTypeClasses #-}
++#ifdef TRUSTWORTHY
++{-# LANGUAGE Trustworthy #-}
++#endif
++-----------------------------------------------------------------------------
++-- |
++-- Module      :  Control.Lens.Action.Type
++-- Copyright   :  (C) 2012-14 Edward Kmett
++-- License     :  BSD-style (see the file LICENSE)
++-- Maintainer  :  Edward Kmett <ekmett@gmail.com>
++-- Stability   :  experimental
++-- Portability :  non-portable
++--
++----------------------------------------------------------------------------
++module Control.Lens.Action.Type
++  ( -- * Getters and Folds
++    Action
++  , MonadicFold
++  , RelevantMonadicFold
++    -- * Indexed
++  , IndexedAction
++  , IndexedMonadicFold
++  , IndexedRelevantMonadicFold
++    -- * Index-Preserving
++  , IndexPreservingAction
++  , IndexPreservingMonadicFold
++  , IndexPreservingRelevantMonadicFold
++  ) where
++
++import Control.Applicative (Applicative)
++import Control.Lens (Conjoined, Indexable)
++import Data.Functor.Apply (Apply)
++import Prelude ()
++
++import Control.Lens.Action.Internal (Effective)
++
++-------------------------------------------------------------------------------
++-- Actions
++-------------------------------------------------------------------------------
++
++-- | An 'Action' is a 'Getter' enriched with access to a 'Monad' for side-effects.
++--
++-- Every 'Getter' can be used as an 'Action'.
++--
++-- You can compose an 'Action' with another 'Action' using ('Prelude..') from the @Prelude@.
++type Action m s a = forall f r. Effective m r f => (a -> f a) -> s -> f s
++
++-- | An 'IndexedAction' is an 'IndexedGetter' enriched with access to a 'Monad' for side-effects.
++--
++-- Every 'Getter' can be used as an 'Action'.
++--
++-- You can compose an 'Action' with another 'Action' using ('Prelude..') from the @Prelude@.
++type IndexedAction i m s a = forall p f r. (Indexable i p, Effective m r f) => p a (f a) -> s -> f s
++
++-- | An 'IndexPreservingAction' can be used as a 'Action', but when composed with an 'IndexedTraversal',
++-- 'IndexedFold', or 'IndexedLens' yields an 'IndexedMonadicFold', 'IndexedMonadicFold' or 'IndexedAction' respectively.
++type IndexPreservingAction m s a = forall p f r. (Conjoined p, Effective m r f) => p a (f a) -> p s (f s)
++
++-------------------------------------------------------------------------------
++-- MonadicFolds
++-------------------------------------------------------------------------------
++
++-- | A 'MonadicFold' is a 'Fold' enriched with access to a 'Monad' for side-effects.
++--
++-- A 'MonadicFold' can use side-effects to produce parts of the structure being folded (e.g. reading them from file).
++--
++-- Every 'Fold' can be used as a 'MonadicFold', that simply ignores the access to the 'Monad'.
++--
++-- You can compose a 'MonadicFold' with another 'MonadicFold' using ('Prelude..') from the @Prelude@.
++type MonadicFold m s a = forall f r. (Effective m r f, Applicative f) => (a -> f a) -> s -> f s
++type RelevantMonadicFold m s a = forall f r. (Effective m r f, Apply f) => (a -> f a) -> s -> f s
++
++-- | An 'IndexedMonadicFold' is an 'IndexedFold' enriched with access to a 'Monad' for side-effects.
++--
++-- Every 'IndexedFold' can be used as an 'IndexedMonadicFold', that simply ignores the access to the 'Monad'.
++--
++-- You can compose an 'IndexedMonadicFold' with another 'IndexedMonadicFold' using ('Prelude..') from the @Prelude@.
++type IndexedMonadicFold i m s a = forall p f r. (Indexable i p, Effective m r f, Applicative f) => p a (f a) -> s -> f s
++type IndexedRelevantMonadicFold i m s a = forall p f r. (Indexable i p, Effective m r f, Apply f) => p a (f a) -> s -> f s
++
++-- | An 'IndexPreservingFold' can be used as a 'Fold', but when composed with an 'IndexedTraversal',
++-- 'IndexedFold', or 'IndexedLens' yields an 'IndexedFold' respectively.
++type IndexPreservingMonadicFold m s a = forall p f r. (Conjoined p, Effective m r f, Applicative f) => p a (f a) -> p s (f s)
++type IndexPreservingRelevantMonadicFold m s a = forall p f r. (Conjoined p, Effective m r f, Apply f) => p a (f a) -> p s (f s)
