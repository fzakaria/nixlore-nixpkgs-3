From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell generic-builder: Always use separate pkg db for custom setup
Date: Wed, 20 Jun 2018 05:41:15 +0000
Message-ID: <41939.r130245857@nixpkgs.nixlore.dev>
In-Reply-To: <41939@nixpkgs.nixlore.dev>
References: <41939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41939#pullrequestreview-130245857
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not feel right to have that code in Nixpkgs. IMHO, it belongs into `cabal2nix` at https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L35.

Also, I don't understand why this change is applied to all `Cabal_*` attributes. As far as I know, `Cabal_1_*` does need depend on `parsec`, right`?  So the addition should be unnecessary there. Furthermore, both of these libraries are core libraries in ghc 8.4.x and beyond, so these additions shouldn't be necessary for that compiler either.
