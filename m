From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overriding cabal in ghc
Date: Mon, 02 Sep 2019 05:06:58 +0000
Message-ID: <67761.c527003047@nixpkgs.nixlore.dev>
In-Reply-To: <67761@nixpkgs.nixlore.dev>
References: <67761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67761#issuecomment-527003047
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as everyone I am very annoyed that hie doesn't work with cabal 3 but I don't think nixos-unstable should go out of its way to solve this. 
I don't think we will see HIE support new builds before a few months.
If we don't modify nixpkgs, solutions are:
- pinning nixpkgs for haskell modules (which I do)
- explain how to make hie work with nixos-unstable in an overlay (how is that even possible since cbal is bundled with ghc : would changing cabal-install be enough ? just revert ghc865 changes ?)
- wait for a quickfix to hie. They would be picked up by all-hies ?!
