From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Thu, 20 Jul 2023 14:18:26 +0000
Message-ID: <49862.c1644012818@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-1644012818
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil

> This has the potential to break a lot of things, there's a lot of deployment/CI systems that rely on various fetchers to have the same derivation name for caching and store copying. As long as we have that, the derivation name should either not be changed at all and stay a constant "source", or all types of fetchers should switch to the same name and synchronize that change, which is not trivial because you can have arbitrary combinations of Nix, Nixpkgs (and Hydra).

Like I repeatedly pointed out, this is factually incorrect, let's look at current `master`:

- https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/default.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchhg/default.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchsvn/default.nix

none of those use the `<hash>-source` naming scheme. Only `fetchzip`-derived fetchers and Nix's `builtins.fetch*` do. So, before this being applied, on today's master:

- *if you replace `bultins.fetchGit`, or `bultins.fetchTarball` with `pkgs.fetchgit` in your nix expression, it will cause a rebuild;*
- *if you replace `bultins.fetchGit` with `pkgs.fetchhg`, it will cause a rebuild.*

Only switching from `builtins.fetch*` to `pkgs.fetchFromGithub` and other `pkgs.fetchzip`-derived things will not cause a rebuild.

So, if you want minimal rebuilds, changing the Nixpkgs builders using custom names to use `<hash>-source` makes more sense, but

a) it would be a similarly incompatible change (see below), also then you'd have to argue with package maintainers that use custom names for their `src` builders,
b) it makes /nix/store even harder to explore, users would be even sadder than they are today.

As to caching, like I explained above, the impact of this is basically one huge rebuild that ends up reusing all the data via hardlinks in nix-store, which developers will have to re-download, once. Users don't install sources, so given this is over `staging`, they won't be impacted in any way more than usual when `staging` merges into `master` at all.

> In addition, as is, this PR breaks the sourceRoot's of third-party derivations using these fetchers. Yes we can fix those instances in Nixpkgs, but we can't for third-parties. This is a backwards-incompatible change and should therefore not be accepted like this.

True. But switching to `<hash>-source` everywhere in Nixpkgs would cause the same problem of "out-of-tree derivations have broken  `sourceRoot`s now".

Since Nixpkgs does not have a way to version nix expressions (a-la my `configVersion` proposal of https://github.com/NixOS/rfcs/pull/33#issuecomment-420447235) I'm not sure what you expect me to do there. We can only add a note to the release notes AFAICS.

As to the first 3 patches in the sequence, I could make an RFC, alright. But would you be agreeable to merging 4th and later patches first without an RFC if I PR them separately? They make a lot of sense regardless of the naming scheme as they will make switching either way trivial. I would like to have at least some progress before committing to writing an RFC for this.
