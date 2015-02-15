From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellngPackages - ghc-mod doesn't seem to pick up libraries
Date: Sun, 15 Feb 2015 16:17:46 +0000
Message-ID: <6358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6358
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with a ~/.nixpkgs/config.nix like
```
{
  packageOverrides = pkgs : rec {

  haskellEnv = pkgs.haskellngPackages.ghcWithPackages (p: with p; [
         cabal-install hoogle ghc-mod turtle
  ]);

};

}
```
haskellEnv installed and file a.hs
```
module Main (main) where

import Turtle
import qualified Data.Text as T

main = view $ ls $ fromText $ T.pack "/tmp"
```
ghc compiles fine, but ghc-mod doesn't find the packages:
```
miguel@miguel-MacBookPro:~/bin$ which ghc
/home/miguel/.nix-profile/bin/ghc
miguel@miguel-MacBookPro:~/bin$ which ghc-mod
/home/miguel/.nix-profile/bin/ghc-mod
miguel@miguel-MacBookPro:~/bin$ ghc --make /tmp/a.hs
[1 of 1] Compiling Main             ( /tmp/a.hs, /tmp/a.o )
Linking /tmp/a ...
miguel@miguel-MacBookPro:~/bin$ ghc-mod check /tmp/a.hs
/tmp/a.hs:4:18:Could not find module ‘Data.Text’Perhaps you meant Data.Set (from containers-0.5.5.1)Use -v to see a list of the files searched for.
/tmp/a.hs:3:8:Could not find module ‘Turtle’Use -v to see a list of the files searched for.
```
On the other hand when using nix-shell with a shell.nix with package turtle and text and ghc-mod, ghc-mod works well...
```
miguel@miguel-MacBookPro:~/bin$ cat ~/bin/shell.nix 
with (import <nixpkgs> {}).pkgs;
let pkg = haskellngPackages.callPackage
            ({ mkDerivation, base, turtle, cabal-install, ghc-mod }:
             mkDerivation {
               pname = "bin";
               version = "0.1";
               src = ./.;
               isLibrary = false;
               isExecutable = true;
               buildDepends = [
                 base turtle
               ];
               buildTools = [ cabal-install ghc-mod];
               license = stdenv.lib.licenses.gpl3;
             }) {};
in
  pkg.env
miguel@miguel-MacBookPro:~/bin$ nix-shell

[nix-shell:~/bin]$ ghc-mod check /tmp/a.hs
/tmp/a.hs:6:1:Warning: Top-level binding with no type signature: main :: IO ()

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6358
