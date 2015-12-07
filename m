From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix-shell as shebang for ghcWithPackages
Date: Mon, 07 Dec 2015 00:00:19 +0000
Message-ID: <11514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11514
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
I'm trying to use nix-shell as an interpreter.
Running this
``` haskell
#! /usr/bin/env nix-shell
#! nix-shell -i runghc -p haskellPackages.scotty haskellPackages.blaze-html

{-# LANGUAGE OverloadedStrings #-}

import Web.Scotty

import qualified Text.Blaze.Html5 as H
import Text.Blaze.Html5 (toHtml, Html)
import Text.Blaze.Html.Renderer.Text (renderHtml)

greet :: String -> Html
greet user = H.html $ do
  H.head $
    H.title "Welcome!"
  H.body $ do
    H.h1 "Greetings!"
    H.p ("Hello " >> toHtml user >> "!")

app = do
  get "/" $
    text "Home Page"

  get "/greet/:name" $ do
    name <- param "name"
    html $ renderHtml (greet name)

main :: IO ()
main = scotty 8000 app
```
And getting `Could not find module 'Web.Scotty'`.
Ok, I'm trying to run with
``` haskell
#! /usr/bin/env nix-shell
#! nix-shell -i runghc -p "haskellPackages.ghcWithPackages (pkgs: with pkgs; [scotty blaze-html])" 

{-# LANGUAGE OverloadedStrings #-}

import Web.Scotty
.....
```
And getting `build input haskellPackages.ghcWithPackages) does not exist`.
What do I need to do to run my program as `./foo.hs`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11514
