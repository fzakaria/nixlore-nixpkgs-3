From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hfsevents: fix build
Date: Mon, 18 Jul 2016 16:01:25 +0000
Message-ID: <17046.c233373876@nixpkgs.nixlore.dev>
In-Reply-To: <17046@nixpkgs.nixlore.dev>
References: <17046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17046#issuecomment-233373876
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, `cabal2nix` generates what looks like an okay `.nix` file when I run it on Darwin. Ultimately, the dependencies have to be behind a `nix` conditional whose semantics match the `Cabal` conditional guarding the `buildable` setting. To catch most cases, we can generate the `nix` expression posing as a Linux then a Darwin machine, and put the differences behind a `nix` conditional.

This came up in an [older Issue](https://github.com/NixOS/cabal2nix/issues/217). Given that the tentative solution there doesn't seem to be effective yet, it would be nice to at least un-break `stack` installation so that `nixpkgs` can be used to provision a Haskell development environment on Darwin.
