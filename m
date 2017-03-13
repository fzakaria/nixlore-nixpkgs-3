From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmonad recompile fails
Date: Mon, 13 Mar 2017 16:21:27 +0000
Message-ID: <23849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23849
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to set up dzen on xmonad, `xmonad --recompile` fails.

### Steps to reproduce

I have an `xmonad.hs` like
```
import XMonad
import XMonad.Hooks.DynamicLog

main = xmonad =<< dzen defaultConfig
              { modMask = mod4Mask  -- super instead of alt (usually Windows key)
              , terminal = "urxvt"
              }
```
(I think this is right? It's basically verbatim from http://xmonad.org/xmonad-docs/xmonad-contrib/XMonad-Hooks-DynamicLog.html)

When I `xmonad --recompile`, though, I get an xmessage with
```
xmonad.hs:2:1: error:
    Failed to load interface for âXMonad.Hooks.DynamicLogâ
    Use -v to see a list of the files searched for.
```
I'm a novice with xmonad, but searches for the errors give suggests like "you're missing certain Haskell packages", which makes me wonder if the xmonad-with-packages doesn't include the DynamicLog stuff?

## Technical details
* System: 16.09.1803.40de598 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "16.09.1803.40de598"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23849
