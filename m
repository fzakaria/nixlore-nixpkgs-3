From: "tiqs" <tiqs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal haddock 'cannot satisfy -package-id'
Date: Fri, 02 May 2014 00:54:16 +0000
Message-ID: <2468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2468
X-GitHub-Login: tiqs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When developing in Haskell in a separate environment, the 'cabal haddock' command fails with:

$ cabal haddock --executables
```
Running Haddock for simplegrep-0.1.0.0...
Preprocessing executable 'simple_grep' for simplegrep-0.1.0.0...
<command line>: cannot satisfy -package-id optparse-applicative-0.7.0.2-af1b3a8bf37f7dacad4efe79e009e700
    (use -v for more information)
```
'cabal build' works fine.

Details:

simple_grep.cabal:
``` cabal
name:                simplegrep
version:             0.1.0.0
license-file:        LICENSE
author:              asdf
build-type:          Simple
cabal-version:       >=1.10

executable simple_grep
  main-is:           simple_grep.hs
  build-depends:     base >=4.6 && <4.7, bytestring, optparse-applicative
  default-language:  Haskell2010
```
simple_grep.hs
``` haskell
import System.Environment
import System.IO
import Control.Monad
import Options.Applicative
import Data.Monoid
import qualified Data.ByteString.Lazy.Char8 as BL
import qualified Data.ByteString.Char8 as B

-- | Reads a file.
data Opts = Opts String (Maybe String)
getLines :: Handle -> IO [B.ByteString]
getLines h = liftM (map BL.toStrict . BL.lines) (BL.hGetContents h)

-- | Filters a list text lines.
filterLines :: B.ByteString -> [B.ByteString] -> [B.ByteString]
filterLines p = filter (p `B.isInfixOf`)

-- | Finds all of the lines cointaining a string in a file.
grep :: String -> Handle -> IO ()
grep p h = do
    text <- getLines h
    mapM_ B.putStrLn $ filterLines (B.pack p) text

-- | Parses command line options.
parseOpts :: Opts -> IO ()
parseOpts (Opts p (Just f)) = withFile f ReadMode $ grep p
parseOpts (Opts p Nothing)  = grep p stdin

-- | Entry function.
main :: IO ()
main = execParser opts >>= parseOpts
    where
        parser = Opts
            <$> argument str (metavar "PATTERN")
            <*> optional (argument str $ metavar "FILE")
        opts   = info parser mempty
```
default.nix (environment config, used by running 'nix-shell')
``` nix
{ haskellPackages ? (import <nixpkgs> {}).haskellPackages }:
let
   inherit (haskellPackages) cabal cabalInstall_1_18_0_2
     optparseApplicative QuickCheck cabal2nix;
in cabal.mkDerivation (self: {
   pname = "simple_grep";
   version = "1.0";
   src = ./.;
   buildDepends = [
     optparseApplicative
     QuickCheck
   ];
   buildTools = [ cabalInstall_1_18_0_2 cabal2nix ];
   enableSplitObjs = false;
})
```
cabal -V
```
cabal-install version 1.18.0.2
using version 1.18.1.2 of the Cabal library
```
haddock -V
```
Haddock version 2.13.2, (c) Simon Marlow 2006
Ported to use the GHC API by David Waern 2006-2008
```
cabal haddock --executables -v
```
Running Haddock for simplegrep-0.1.0.0...
'/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/bin/haddock' '--ghc-version'
creating dist/build
creating dist/build/autogen
'/nix/store/hz2h1zcmpywp9f30wdq48mbp91pd11wh-ghc-7.6.3-wrapper/bin/ghc' '--print-libdir'
Preprocessing executable 'simple_grep' for simplegrep-0.1.0.0...
copy ./simple_grep.hs to dist/build/tmp-32484/./simple_grep.hs
creating dist/doc/html/simplegrep/simple_grep
/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/bin/haddock --prologue=dist/doc/html/simplegrep/simple_grep/haddo
ck-prolog32484.txt --dump-interface=dist/doc/html/simplegrep/simple_grep/simplegrep.haddock --optghc=-package-name --op
tghc=simplegrep-0.1.0.0 --verbosity=1 --html --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.
6.3/share/doc/ghc/html/libraries/array-0.4.0.1,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/ghc/html
/libraries/array-0.4.0.1/array.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/sh
are/doc/ghc/html/libraries/base-4.6.0.1,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/ghc/html/librar
ies/base-4.6.0.1/base.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/g
hc/html/libraries/bytestring-0.10.0.2,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/ghc/html/librarie
s/bytestring-0.10.0.2/bytestring.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/
share/doc/ghc/html/libraries/deepseq-1.3.0.1,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/ghc/html/l
ibraries/deepseq-1.3.0.1/deepseq.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/
share/doc/ghc/html/libraries/directory-1.2.0.1,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/ghc/html
/libraries/directory-1.2.0.1/directory.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-
7.6.3/share/doc/ghc/html/libraries/filepath-1.3.0.1,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/ghc
/html/libraries/filepath-1.3.0.1/filepath.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-g
hc-7.6.3/share/doc/ghc/html/libraries/ghc-prim-0.3.0.0,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/
ghc/html/libraries/ghc-prim-0.3.0.0/ghc-prim.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8
c-ghc-7.6.3/share/doc/ghc/html/libraries/integer-gmp-0.5.0.0,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/shar
e/doc/ghc/html/libraries/integer-gmp-0.5.0.0/integer-gmp.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxz
cybl91pdd0q8c-ghc-7.6.3/share/doc/ghc/html/libraries/old-locale-1.0.0.5,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc
-7.6.3/share/doc/ghc/html/libraries/old-locale-1.0.0.5/old-locale.haddock --read-interface=file:///nix/store/if8hs2z94p
rp0kfwz23b2pfzqwh8vyml-haskell-optparse-applicative-ghc7.6.3-0.7.0.2/share/doc/optparse-applicative-0.7.0.2/html,/nix/s
tore/if8hs2z94prp0kfwz23b2pfzqwh8vyml-haskell-optparse-applicative-ghc7.6.3-0.7.0.2/share/doc/optparse-applicative-0.7.
0.2/html/optparse-applicative.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/sha
re/doc/ghc/html/libraries/process-1.1.0.2,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/ghc/html/libr
aries/process-1.1.0.2/process.haddock --read-interface=file:///nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/sha
re/doc/ghc/html/libraries/time-1.4.0.1,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/ghc/html/librari
es/time-1.4.0.1/time.haddock --read-interface=file:///nix/store/s6npj7gd6c53dvnl8870ssx5gk3kf6rv-haskell-transformers-g
hc7.6.3-0.3.0.0/share/doc/transformers-0.3.0.0/html,/nix/store/s6npj7gd6c53dvnl8870ssx5gk3kf6rv-haskell-transformers-gh
c7.6.3-0.3.0.0/share/doc/transformers-0.3.0.0/html/transformers.haddock --read-interface=file:///nix/store/43fvxiwmnim4
4rw6qxzcybl91pdd0q8c-ghc-7.6.3/share/doc/ghc/html/libraries/unix-2.6.0.1,/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-gh
c-7.6.3/share/doc/ghc/html/libraries/unix-2.6.0.1/unix.haddock --odir=dist/doc/html/simplegrep/simple_grep --title=simp
le_grep --optghc=-fbuilding-cabal-package --optghc=-O --optghc=-outputdir --optghc=dist/build --optghc=-odir --optghc=d
ist/build/tmp-32484 --optghc=-hidir --optghc=dist/build/tmp-32484 --optghc=-stubdir --optghc=dist/build/tmp-32484 --opt
ghc=-i --optghc=-idist/build --optghc=-i. --optghc=-idist/build/autogen --optghc=-Idist/build/autogen --optghc=-Idist/b
uild --optghc=-optP-include --optghc=-optPdist/build/autogen/cabal_macros.h --optghc=-hide-all-packages --optghc=-packa
ge-id --optghc=base-4.6.0.1-02ac91ff7de681afee6a8fa62f0c87f3 --optghc=-package-id --optghc=bytestring-0.10.0.2-af9d348c
e49438db8d6083fb479dbb53 --optghc=-package-id --optghc=optparse-applicative-0.7.0.2-af1b3a8bf37f7dacad4efe79e009e700 --
optghc=-XHaskell2010 -B/nix/store/43fvxiwmnim44rw6qxzcybl91pdd0q8c-ghc-7.6.3/lib/ghc-7.6.3 dist/build/tmp-32484/./simpl
e_grep.hs
<command line>: cannot satisfy -package-id optparse-applicative-0.7.0.2-af1b3a8bf37f7dacad4efe79e009e700
    (use -v for more information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2468
