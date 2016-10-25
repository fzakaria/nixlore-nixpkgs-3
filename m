From: "themoritz" <themoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: react-flux can't be built with ghcjs.
Date: Tue, 25 Oct 2016 17:15:42 +0000
Message-ID: <16583.c256099748@nixpkgs.nixlore.dev>
In-Reply-To: <16583@nixpkgs.nixlore.dev>
References: <16583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16583#issuecomment-256099748
X-GitHub-Login: themoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a workaround:

Use `cabal2nix` to generate a nix expression for react-flux: `cabal2nix cabal://react-flux > react-flux.nix`.

Edit the file and add the missing `ghcjs-base` dependency.

Then override `react-flux` using that file:
```
{ pkgs ? import <nixpkgs> {}, compiler ? "ghcjs" }: 
let
  haskellPackages = pkgs.haskell.packages.${compiler};
  myPackages = pkgs.recurseIntoAttrs (
    haskellPackages.override {
      overrides = self: super: {
        react-flux = self.callPackage (import ./react-flux.nix) {};
      };
    }
  );
in
  myPackages.callPackage ./foo.nix { }

```
