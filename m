From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Fri, 12 Feb 2021 12:08:22 +0000
Message-ID: <87903.c778157651@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-778157651
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > You mean, potentially? Often Agda libraries will still compile with a newer Agda.
> > > 
> > > 
> > > I know for a fact that `standard-library-1.5` does not compile with current master agda for example. I would consider this quite a large breakage (I am referring to major versions, bug fix versions are fine)
> > 
> > 
> > Yes that would be a huge breakage. But does it compile with the latest released (i.e on hackage) version? Those are the relevant ones for us, I think.
> 
> I am making the point that at some point Agda 2.6.2 will be released, and whatever version of the standard-library that currently exists at that point will no longer work

Fair point. How do we work around that then? If we don't want to maintain older versions of Agda, it seems like the only way is to mark it broken then until a fix is out (which will probably not take too long)?

> > > And in reply to "We can still have older versions of Agda around", what I was trying to say is that precisely this is not possible in nixpkgs.
> > 
> > 
> > I think it is with some effort. Either in `nixpkgs/pkgs/development/haskell-modules/configuration-hackage2nix.yaml` one can pin older versions for something, or we can just use `haskellPackages.callHackage` with some older version of Agda. In the latter case, those older versions are only visible for us.
> 
> You will also have to maintain expressions for all the dependencies of Agda, or they will be updated to incompatible versions in the haskell infrastructure. At this point you would effectively be maintaining a parallel haskell distribution just for Agda. I don't think you'd have much luck getting this merged into nixpkgs

True, at least for those dependencies where Agda requires an older version. That's probably the latest point when the older Agda version needs to be dropped.
