From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added gimp development version
Date: Fri, 09 Jan 2015 20:18:32 +0000
Message-ID: <5647.c69392541@nixpkgs.nixlore.dev>
In-Reply-To: <5647@nixpkgs.nixlore.dev>
References: <5647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5647#issuecomment-69392541
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So where would be the right place to drop such packages?
> > Anywhere but (upstream) nixpkgs? ;-)

You insist on making specifically upstream NixPkgs less useful and not
the reasonable only stop to get Nix expressions for free software?

> > I'd be glad if there were a place where I can find development packages. If s.o. already wrote an
> > expression I don't unnecessarily have to loose time to write my own one.
> 
> Some thoughts come to mind:
> - Did you try using `overrideDerivation`? I think it works well, very few lines needed to provide your own (exact) version of a package, given that the build system interface is mostly the same. There is usually no need to copy expressions, and you get to update exactly when you want (no need to create pull request, wait for channel updates...).
> - What's the ultimate goal for development packages in nixpkgs? IMHO, nixpkgs is about packaging latest (stable) releases of all open source software. This is a big job. Also tracking git HEAD of "the world", in parallel, is just crazy (IMHO). (I know you just proposed to package _one_ package, which is not crazy, but it's the principle.)

NixPkgs doesn't look like being able to be about packaging latest stable
versions of all the software. NixPkgs seems to be about packaging the
versions someone cares about...

Because no, there is a ton of packages where latest versions are usually
ignored and rarely there is a special effort to get at least some
updates.

We easily give up and keep very old versions as default ones for 
relatively small reasons. Etc.

And yes, there are often good reasons to have a prerelease as an option
and there is often a prerelease as an option.

> > Can we just keep them in a separate branch?
> 
> Slightly better, but I still think few people will use this and it will have a high chance of getting outdated quickly (people loose interest and don't clean up).

Wouldn't be so sure.

What would be the reason to use master, and not just merge master into
it? You get more options this way.

> You could also make a fork of nixpkgs which contains only unreleased/development packages.
> 
> Or help gimp upstream to make releases that can be used in distros.

For example, by lowering the barrier to casually trying out 
prereleases...
