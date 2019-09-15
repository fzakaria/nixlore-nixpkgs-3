From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hledger-flow: missing linked libraries
Date: Sun, 15 Sep 2019 22:40:26 +0000
Message-ID: <68840.c531605671@nixpkgs.nixlore.dev>
In-Reply-To: <68840@nixpkgs.nixlore.dev>
References: <68840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68840#issuecomment-531605671
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this is caused because the author uploads this hledger-flow package to Hackage with `ld-options: -static` set:

http://hackage.haskell.org/package/hledger-flow-0.12.3.1/hledger-flow.cabal

I think the solution is to directly modify the hledger-flow.cabal file to remove this option.

Here is a example of another Haskell package directly modifying the .cabal file before building:

https://github.com/NixOS/nixpkgs/blob/edd3e4574d6566ec3e23ac34ec0c6dfd8f3e8927/pkgs/development/haskell-modules/configuration-nix.nix#L98-L100
