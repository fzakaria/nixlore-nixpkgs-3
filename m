From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker errors in haskell.packages.ghc7103.generic-deriving
Date: Sat, 11 Jun 2016 15:17:48 +0000
Message-ID: <15916.c225369173@nixpkgs.nixlore.dev>
In-Reply-To: <15916@nixpkgs.nixlore.dev>
References: <15916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15916#issuecomment-225369173
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue occurs because:
- haddock-api-2.17.\* requires GHC 8.0
- ghcjs is built using GHC 7.10.3
- haddock 2.17 requires haddock-api 2.17
- there is no version of haddock 2.16 provided

To hack around this I used cabal2nix to create a default.nix for haddock-2.16.1 and edited configuration-ghc-7.10.x.nix to use that version of haddock.

However, the build still fails in the end trying to install ghc-prim.
