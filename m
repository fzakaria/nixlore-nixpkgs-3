From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple application with haskell and sdl2 segfaults
Date: Sun, 06 May 2018 21:29:59 +0000
Message-ID: <39965.c386916408@nixpkgs.nixlore.dev>
In-Reply-To: <39965@nixpkgs.nixlore.dev>
References: <39965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39965#issuecomment-386916408
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you get a segfault running the program like this:
```
#! /usr/bin/env nix-shell
#! nix-shell -i runghc -p "haskellPackages.ghcWithPackages (pkgs: with pkgs; [sdl2])"

{-# LANGUAGE OverloadedStrings #-}
import SDL

main :: IO ()
main = do
  initializeAll
  window <- createWindow "My SDL Application" defaultWindow
  renderer <- createRenderer window (-1) defaultRenderer
  appLoop renderer

appLoop :: Renderer -> IO ()
appLoop renderer = do
  rendererDrawColor renderer $= V4 0 0 255 255
  clear renderer
  rendererDrawColor renderer $= V4 255 255 255 255
  drawPoint renderer $ P $ V2 100 100
  present renderer
  appLoop renderer
```
Just run:
```
nix-shell -p "haskellPackages.ghcWithPackages (pkgs: with pkgs; [sdl2])" --run 'runghc test.hs'
```
It's working for me at least on macOS. IIRC cabal outside of the Nix store is officially unsupported (although it works in most cases). It is usually safest to build the ghc wrapper above in a nix-shell.
