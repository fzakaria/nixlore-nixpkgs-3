From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix in release20.03 is built using GHC881 which is not in cache
Date: Thu, 07 May 2020 23:47:11 +0000
Message-ID: <87184.c625552562@nixpkgs.nixlore.dev>
In-Reply-To: <87184@nixpkgs.nixlore.dev>
References: <87184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87184#issuecomment-625552562
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's failing because bootstrapping ghc 8.8.1 segfaults? https://hydra.nixos.org/build/118296850/nixlog/1/tail

I can get ghc 8.8.2 and 8.8.3 from cache just fine; is it worth supporting 8.8.1 at this point?

Note also that `haskellPackages.cabal2nix` is a cache hit because it looks like `haskellPackages` is still using ghc 8.6.5
