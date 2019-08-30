From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overriding cabal in ghc
Date: Fri, 30 Aug 2019 16:49:36 +0000
Message-ID: <67761.c526671556@nixpkgs.nixlore.dev>
In-Reply-To: <67761@nixpkgs.nixlore.dev>
References: <67761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67761#issuecomment-526671556
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/haskell/haskell-ide-engine (HIE) is an LSP server for haskell (which provides IDE features for text editors such as vim: it helps finding haskell code definition, formatting code, displaying doc etc)
HIE works great except it doesn't support cabal new-build. With cabal 3, one of the component (ghc-mod and cabal-helper, not sure) calls `cabal configure` instead of `cabal v1-configure` which messes up with the software. 

I used to have ghc8.6.5 with cabal 2, now it's  ghc8.6.5 with cabal 3. How can I revert to the previous situation ?

NB: It's not in nixpkgs yet due to issues with ghc-mod etc but https://github.com/Infinisil/all-hies works great
