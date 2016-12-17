From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix
Date: Sat, 17 Dec 2016 09:41:21 +0000
Message-ID: <20637.c267753480@nixpkgs.nixlore.dev>
In-Reply-To: <20637@nixpkgs.nixlore.dev>
References: <20637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-267753480
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's good to see that we are all pretty much on the same page even if the
details are still fuzzy. I might have some time allocated over the holiday
period, I will know next Tuesday.

On Fri, 16 Dec 2016, 22:23 Maarten Hoogendoorn, <notifications@github.com>
wrote:

> @phanimahesh <https://github.com/phanimahesh> Would you mind if yarn2nix
> was a go/rust binary instead of a ruby script?
>
> Not at all. It's just a prototype at the moment and I just like to use
> Ruby to prototype these kinds of things.
>
> @zimbatm <https://github.com/zimbatm> I think it would be more
> maintainable to use yarn's parser directly.
>
> Awesome. I actually know little about javascript; I just want to package
> some stuff.
>
> @zimbatm <https://github.com/zimbatm> Ideally we want the source to be
> fetched by nix but it's not clear to me how to plug that into yarn yet.
> Maybe we can reproduce yarn's file layout and ignore yarn install but I
> suspect there are some hidden complexities there.
>
> @wmertens <https://github.com/wmertens> I was thinking that we can
> reproduce the cache dir layout. After all, we
>
>
> have the full source available.
>
> I tried to do exactly that, but yarn still insists on writing random files
> in that cache directory. When I tried to fill it with the correct packages,
> it still failed because of missing packages.
>
> @wmertens <https://github.com/wmertens> So the node_modules folder is a
> bunch of copies, but when that built
>
>
> application is stored in the nix store, it can be deduped if the optimize
> option is turned on. So that's not a problem.
>
> It's a bit more subtile than that. The directory structure of node_modules
> is a bit weird; npm/yarn support having multiple versions of different
> packages in there. This in itself is not a weird thing to do; Cargo
> supports the same features.
> The problem is that the directory names do not have a version number.
> Having multiple dependency versions is handled by having another
> node_modules directory in a $ROOT_DIR/node_modules/some_package/
> directory. Unfortunately, I could not find any documentation on the exact
> logic of how these decisions are made.
>
> @zimbatm <https://github.com/zimbatm> For now my best idea is that $lang
> provides a lockfile that contains the
>
>
> dependencies, where to fetch then including the SHA. $lang developer
> shouldn't have to commit the generated nix code. Nix knows how to read that
> lockfile and prefetch the dependencies from that. After that it's a bit
> fuzzy and probably varies. Ideally we can build each dependency in
> isolation but it's not always possible.
>
> Fully agreed. Luckily a yarn.lock file contains all that!
> ------------------------------
>
> I would very much appreciate any help with this project ;)
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-267710581>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAMsEHQWABoIju_cUb-C0BOMxQmidxUks5rIw9hgaJpZM4K6DHj>
> .
>
