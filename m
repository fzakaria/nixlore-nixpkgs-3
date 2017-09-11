From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Mon, 11 Sep 2017 13:56:36 +0000
Message-ID: <27923.c328536935@nixpkgs.nixlore.dev>
In-Reply-To: <27923@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#issuecomment-328536935
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't build every commit, and Hydra is quite a strong set of machines now.  (You can get an idea by looking at https://hydra.nixos.org/machines )

Ok, thanks.

> The largest problem here are changes in stdenv and other "mass-rebuild" packages.  We have quite a lot of those nowadays, and doing one staging rebuild in two weeks would probably be an inconveniently slow feedback (for humans fixing the problems there).

More the reason to seriously consider using ccache for staging, I think.

Also, I was wondering if some derivation preprocessing could possibly
help with that. Seems to me that many heavy "mass-rebuild"s are
refactorings of the infrastructure. Wouldn't it be nice if nix could
"partially evaluate" derivations (remove comments, normalize whitespace,
substitute non-recursive shell functions, etc) before assigning them a
hash. Most refactorings wouldn't produce any changes to derivations. One
could actually use that fact for self-assurance when refactoring
(refactor, nix-build, get the same output immediately, "Yay! I have not
f*cked up!").

The only problem I immediately see is that evaluation time for
derivations would go up.

> The worst part of the testing is that half of people isn't even able to build on darwin or aarch64 in any direct way.

I agree. Also Travis.

> - Load averages are considered by the `-l${NIX_BUILD_CORES}` option to make and equivalents.  I'd personally also try a jobserver, as the current way is prone to fluctuations, but it doesn't seem like it could make a significant difference.

I'm not that sure. Last time I measured building two firefoxes in
parallel with `-j${NIX_BUILD_CORES}` I had more than 4x slowdown
(because too many threads compete for CPU caches, I think).

A lot of that was simply wasted because one would expect two firefoxes
to share a lot of code and so they should get a lot of ccache hits.

Another common nix artifact I see frequently:

* run one `nix-store --realise`, starts working as expected,
* run another one with the same derivation, it starts building something
  too, I would expect it to wait with "no build slots".

(Also, "no build slots" stalls and waits, while "no nixbld users" produces an error.)

> - `ccache` could help significantly, but (1) it's slightly risky for
> purity (IIRC Eelco might oppose it)

I'm unsure about a good way to integrate ccache into stdenv myself. I
probably wouldn't trust it to build stdenv (at least, not by default),
and building tiny packages with it seems wasteful, but having an option
of using ccache at least for selected packages like geko and webkit
would be really nice, I think.

> and in the current case of quite many build slaves it wouldn't help that much on Hydra, assuming the cache would be local (and distributed ccache would be quite a notrivial setup).

AFAIK its just works™ over NFS.
