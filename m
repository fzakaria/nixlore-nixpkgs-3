From: "mpardalos" <mpardalos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell project with freeglut gives error
Date: Mon, 08 Mar 2021 10:08:59 +0000
Message-ID: <47415.c792643247@nixpkgs.nixlore.dev>
In-Reply-To: <47415@nixpkgs.nixlore.dev>
References: <47415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47415#issuecomment-792643247
X-GitHub-Login: mpardalos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same issue just using cabal and the derivation from cabal2nix.

Main.hs
```hs
import Graphics.Gloss
main = display (InWindow "Nice Window" (200, 200) (10, 10)) white (Circle 80)
```
nix-gloss-minimal.cabal
```cabal
cabal-version:      2.4
name:               nix-gloss-minimal
version:            0.1.0.0
author:             Michalis Pardalos
maintainer:         m.pardalos@gmail.com

executable nix-gloss-minimal
    main-is:          Main.hs
    build-depends:    
        base >= 4.7 && < 5,
        gloss == 1.13.*
    default-language: Haskell2010
```
Then run
```sh
cabal2nix . --shell > shell.nix
nix-shell
cabal new-run
```
Gives the error
```
freeglut (nix-gloss-minimal):  ERROR:  Internal error <FBConfig with necessary capabilities not found> in function fgOpenWindow
```
