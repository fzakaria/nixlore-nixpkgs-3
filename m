From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Simple application with haskell and sdl2 segfaults
Date: Fri, 04 May 2018 09:00:38 +0000
Message-ID: <39965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39965
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Original issue [here](https://github.com/haskell-game/sdl2/issues/181). A very simple SDL2 test application written in Haskell segfaults. Since it works on other systems, I expect the fault to be somewhere with nixOS.

### Steps to reproduce

1. Copy this into a file with ending `.hs`:
```haskell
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
2. Create a cabal project (and stack project if you want) containing this executable, with dependency `sdl2`
3. In case of cabal, enter a `nix-shell -p pkgconfig SDL2`, build the project, run your executable
4. Segmentation Fault

## Technical details

I'm running this in xmonad.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.132192.ce0d9d638de (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03"`
 - channels(turion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39965
