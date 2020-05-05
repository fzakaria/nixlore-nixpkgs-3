From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Tue, 05 May 2020 06:25:47 +0000
Message-ID: <85136.c623877284@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#issuecomment-623877284
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh It sounds like peti has a use-case for `cabal-install` not pulling in `binutils` or `ghc`.

As far as I know, we don't have any firm guidelines in nixpkgs as to whether build-tools that don't require reference to a compiler should or should not include a reference to the compiler.

I think peti has a good point that you can install `cabal-install` and use it with a ghc or binutils installed a separate way.

However, I'm not sure what other build-tools that can work with multiple compiler versions do in this case.  If you wanted to create an issue (or a post on discourse) and ask for input from other members of the nix community, it would be helpful in deciding what to do here.

Also, it would be helpful to know what exactly `cabal-install` requires `ar` (and `bintools`) for.  Would there ever be a time when you'd want to use a system-installed `bintools` vs a nixpkgs wrapped `bintools`?  Would there ever be a time you wouldn't want to use a nixpkgs wrapped `bintools`?  Is it just to reduce closure size?

-------------------------------------------------

Also, as for your suggestion, I can't recall anywhere in nixpkgs suffixing things to `PATH`, because of the impurity you mention.  Although I guess this would be a potential solution.

If we figured out why `cabal-install` required `bintools`, it might make it easier to figure out whether or not this solution would be reasonable.
