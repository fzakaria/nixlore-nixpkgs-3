From: "echaozh" <echaozh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Elm doesn't build on master branch
Date: Tue, 01 Apr 2014 05:06:58 +0000
Message-ID: <2089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2089
X-GitHub-Login: echaozh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building `nixpkgs.haskellPackages.Elm` from the master branch, the `Setup.hs` script complains that `libraries: does not exist`.

Has anyone actually successfully built the package with the nix expression in the master branch? Is it just me doing it wrong?

I've found a similar issue in the [`Elm` repo](https://github.com/elm-lang/Elm/issues/384) from the Arch Linux package maintainer, and the Elm author basically told him to not use the `Setup.hs`, but `cabal` instead. I fixed my problem on NixOS with a `fetchgit` `src` in the `cabal.mkDerivation` argument..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2089
