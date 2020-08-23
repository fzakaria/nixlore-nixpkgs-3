From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 23 Aug 2020 13:17:44 +0000
Message-ID: <63720.c678773526@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-678773526
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm continuing having troubles with updating NixOS on Raspberry Pi 4. The package Trifecta fails some tests. I'm curious whether the failures are reproduceable. The issue seems to be similar to this: https://gitlab.haskell.org/ghc/ghc/-/issues/15275 Those with working Raspberry Pi 4 setups, does `nix-env -f "<nixpkgs>" -iA haskellPackages.trifecta` build and install the package properly?

It seems that that the dependency chain that requires Trifecta is raspberrypi-builder.sh→shellcheck-0.7.1→pandoc-2.9.2.1→haddock-library-1.8.0→tree-diff-0.1. raspberrypi-builder.sh is the one of this PR: https://github.com/NixOS/nixpkgs/pull/91295
