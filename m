From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Wed, 11 Jul 2018 16:25:47 +0000
Message-ID: <43070.c404230741@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070#issuecomment-404230741
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does something like ghci still work with this? I would think that it wouldn't be able to find the right dependencies outside of cabal2nix. We may need to tell GHC at build time where the destination will be - otherwise you will only be able to use GHC base outside of a Nix builder with something like this:

```
haskellPackages.ghcWithPackages (self: [ self.base ])
```
