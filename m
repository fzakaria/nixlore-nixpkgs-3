From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: remove souper-2017-03-23
Date: Tue, 14 May 2019 23:38:00 +0000
Message-ID: <61509.c492449333@nixpkgs.nixlore.dev>
In-Reply-To: <61509@nixpkgs.nixlore.dev>
References: <61509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61509#issuecomment-492449333
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see no usefulness of deleting older LLVM packages. I find useful their presence in nixpkgs, unrelated to the two packages which need them.

Getting rid of older packages is essential in the long run for the sustainability of Nixpkgs. Perhaps I am the outlier here, but many people share this view of yours, and I don't agree with it:

  - Having packages built and shipped to users is effectively an endorsement that maintainers or other users will dedicate time to issues that arise with them. This clearly isn't always true for most packages, and even if it was, it's applied very un-evenly. This very ticket is doing bikeshedding over adding an alias with a deprecation warning for an extremely, *extremely* niche package that doesn't carry its weight and likely has zero actual users, if it ever had any noticeable number before. It is literally so insignificant that keeping around `llvmPackages_4` could be considered a literal waste of *physical energy* wasted due to compilation, because one of its only needed dependent packages is completely unused in every way. It probably takes 10x longer to compile this one dependency than the unused thing that needs it, that's just a waste no matter how you cut it.

  - Every single package increases the "surface area" of the project and means that doing things like removing old APIs that might be in use, old dependencies, etc becomes far more difficult in the long run, regardless of their actual utility to any user. This looks good when you want to boast about "we support a huge number of packages!" and it's a nightmare when you need to fix a build error because a stdenv upgrade occurred, or someone updated a dependency and broke this thing, so now you want a private copy because the new version has an API change/regression, etc etc. The complexity never feels like much in isolation but accumulates significantly over time.
Not only does deleting this code get rid of one package we have to maintain, these kinds of things often lead to *several other* simplifications, especially for complex expressions that must sustain multiple versions. It would be different if older LLVM versions were still under some support policy (Postgres has 5 major versions and we support them for 5 years, as upstream does, which seems viable), but these packages are effectively abandonware that have diverged from upstream.

  - Every additional packages literally adds time and compilation to all of our software builders, the size and memory use of evaluations, etc. Cutting down on this as much as we can would likely save hours -- cumulatively saving days -- of compilation time on Hydra. Hydra is a finite resource and we do not have an unlimited cheque to spin up 10,000 cloud instances forever. Compute resources for the build machines are probably are most vital resource to conserve for smooth usage of the cache.

The third point is really the thing I think few people appreciate in any way. Everyone believes that as long as a package still "compiles" it should be left alone, even when it is completely unmaintained and has nearly no users -- but this is effectively a way of *externalizing* the cost of package maintenance onto random people and the build farm, because "I don't maintain that package, but I guess 3 people on Earth use it once a year, so we should let Hydra use 10 cores to build it for 30 minutes, also I might need it once for 20 minutes a year from now" -- when all that time could be vastly spent compiling more useful packages and reducing churn/turnaround for detecting failures, etc. Combined with the fact Nix painlessly handles a huge problem in most toolchains (multiple versions, private library vendoring, etc), it's very "attractive" to go overboard here.

---

This also leads into your point about NUR and removing older clang -- if, tomorrow, you find a package in NUR or elsewhere that needs clang_35, well then, *you should add clang_35 to NUR and use it from there*, and add it to NUR. If you find a project and it only requires Clang 3.5, and we do not have this 3-5 year old package, and you want to include it upstream in Nixpkgs -- you should ask yourself first *if it is actually worth adding upstream* if that's the case, and think hard about *why* it has to use that old version, and why it can't be replaced/use a newer one, and why it's absolutely super important it exists in upstream (because it has 100,000,000 users all over the globe or whatever.) If you want to add it because there are 5 people including you who want to use it and the last commit to the project was 5 years ago and there are multiple alternatives -- it probably *should not* be in upstream, and it should be in NUR.

This also segues into a dynamic that happens all the time: even if a package takes 2 hours to compile and there's only 1 user in the entire project, the moment you suggest "remove it from upstream, move it to NUR, you can use it from there" the complaint soon becomes "well now I have to compile it, and I don't like that". In my opinion: that's just too damn bad. The needs of one person compiling an expression on their own machine once every 6 months for a one-off piece of software is *vastly* dwarfed by the needs of Nixpkgs as a project.

In the end, this stuff does help us listing off total package counts and treat old expressions like they're on display in a museum, which is nice for boasting about the project, but awful for sustainability and maintainability in the long run.
