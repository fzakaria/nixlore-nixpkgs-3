From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make cabal install fail
Date: Sat, 25 Oct 2014 21:57:54 +0000
Message-ID: <4666.c60498839@nixpkgs.nixlore.dev>
In-Reply-To: <4666@nixpkgs.nixlore.dev>
References: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60498839
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it’s just that cabal should only ever be used for `cabal repl` and `cabal run` in conjunction with nix. Installing user packages is bound to get GHC confused since it searches those locations and we don’t want duplicates, and installing globally is of course not possible since the user doesn’t have write permission to the store, which is definitely confusing for the user.

My original idea on #nixos was to patch cabal-install so that usage of all the subcommands that aren’t “repl” or “run” will just make cabal print “No, you can’t do that,” and possibly give some more specific help for certain subcommands (e.g. `cabal install` will print “Use nix-env instead.”).

> On Oct 25, 2014, at 2:38 PM, Peter Simons notifications@github.com wrote:
> 
> I'm not sure whether I have enough context to understand this issue. In what way does cabal install not work, exactly? As far as I know, there are some use cases where it doesn't work (i.e. it doesn't interact well with ghc-wrapper) and some where it does work (i.e. in combination with ghcWithPackages and sandboxes). So I'm not sure what particular use-case you are referring to?
> 
> Anyway, I totally agree that we need Haskell documentation in the manual. This subject is sadly under-documented. I'll write a chapter about it in time for the 14.11 release branch.
> 
> —
> Reply to this email directly or view it on GitHub https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60498352.
