From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix
Date: Fri, 16 Dec 2016 20:36:37 +0000
Message-ID: <20637.c267690124@nixpkgs.nixlore.dev>
In-Reply-To: <20637@nixpkgs.nixlore.dev>
References: <20637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-267690124
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
> Ideally we want the source to be fetched by nix but it's not clear to me
> how to plug that into yarn yet. Maybe we can reproduce yarn's file layout
> and ignore yarn install but I suspect there are some hidden complexities
> there.
>
I was thinking that we can reproduce the cache dir layout. After all, we
have the full source available.


> Another solution would be to work with yarn to see if we can pass them the
> list of source derivations.
>
Actually that might work too, maybe with some sort of plugin system if we
can't come up with something that upstream would want to support. What
would that look like, ideally?


> Regarding the node_modules folder, it's not practical to use symlinks in
> there unfortunately.
>
I was not referring to that; AFAICT, Yarn uses its cache dir to store
tarballs and build products. These build products are then copied into
node_modules, so most likely the build product folders can be symlinks.

So the node_modules folder is a bunch of copies, but when that built
application is stored in the nix store, it can be deduped if the optimize
option is turned on. So that's not a problem.
