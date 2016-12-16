From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix
Date: Fri, 16 Dec 2016 21:03:18 +0000
Message-ID: <20637.c267695338@nixpkgs.nixlore.dev>
In-Reply-To: <20637@nixpkgs.nixlore.dev>
References: <20637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-267695338
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright that makes sense. I have a notion that this same problem is quite
general to all package managers. The difficulty for nix is that we don't
want to deal with dependency resolution, only work over a resolved set. We
want to fetch the dependencies but not deal with installing them. But
provide library dependencies for C extensions. And finally link the result
so the package can use them.

So that means nix and $lang package manager are quite intertwined. If we
can figure out the right interfaces for each of these steps, it will be
much easier to communicate with $lang and ask them to insert the proper
hooks where we need them.

For now my best idea is that $lang provides a lockfile that contains the
dependencies, where to fetch then including the SHA. $lang developer
shouldn't have to commit the generated nix code. Nix knows how to read that
lockfile and prefetch the dependencies from that. After that it's a bit
fuzzy and probably varies. Ideally we can build each dependency in
isolation but it's not always possible.

If there is a package repository like rubygems or npn we should push for
having the SHA included to make things faster. The SHA must be calculated
the same way as nix though.

Hmm that's it for now. Not really helping this issue in particular.

On Fri, 16 Dec 2016, 20:36 Wout Mertens, <notifications@github.com> wrote:

> >
> > Ideally we want the source to be fetched by nix but it's not clear to me
> > how to plug that into yarn yet. Maybe we can reproduce yarn's file layout
> > and ignore yarn install but I suspect there are some hidden complexities
> > there.
> >
> I was thinking that we can reproduce the cache dir layout. After all, we
> have the full source available.
>
>
> > Another solution would be to work with yarn to see if we can pass them
> the
> > list of source derivations.
> >
> Actually that might work too, maybe with some sort of plugin system if we
> can't come up with something that upstream would want to support. What
> would that look like, ideally?
>
>
> > Regarding the node_modules folder, it's not practical to use symlinks in
> > there unfortunately.
> >
> I was not referring to that; AFAICT, Yarn uses its cache dir to store
> tarballs and build products. These build products are then copied into
> node_modules, so most likely the build product folders can be symlinks.
>
> So the node_modules folder is a bunch of copies, but when that built
> application is stored in the nix store, it can be deduped if the optimize
> option is turned on. So that's not a problem.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-267690124>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAMsNQzJh7dXxWHjTU2aEtlAIQiRCYkks5rIvZXgaJpZM4K6DHj>
> .
>
