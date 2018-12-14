From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce DWARF-enabled Haskell package set
Date: Fri, 14 Dec 2018 05:06:15 +0000
Message-ID: <51987.c447214739@nixpkgs.nixlore.dev>
In-Reply-To: <51987@nixpkgs.nixlore.dev>
References: <51987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51987#issuecomment-447214739
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, here we are:

```nix
let
  withDwarf = haskellPackages: haskellPackages.override {
    overrides = self: super: {
      mkDerivation = xs: super.mkDerivation (xs //
        { configureFlags = (xs.configureFlags or "") + "--ghc-options=-g --disable-executable-stripping --disable-library-stripping"; }
      );
    };
  };
```
