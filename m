From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Thu, 09 Aug 2018 03:21:36 +0000
Message-ID: <44529.c411624086@nixpkgs.nixlore.dev>
In-Reply-To: <44529@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#issuecomment-411624086
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed this with the maintainer of gi-vte:

https://github.com/haskell-gi/haskell-gi/issues/183

He suggested that it is actually *incorrect* that depending on `vte` does not make the GTK development files visible in the environment.  Other Gnome packages appear to work like this (for example, [gtk-sourceview](https://github.com/NixOS/nixpkgs/blob/42eca7ca2debc8eadc21a25011b55171b2db730f/pkgs/development/libraries/gtksourceview/3.x.nix#L15-L20)), and their corresponding `gi-*` haskell packages compile correctly (for example, gi-gtksource).

I went digging to figure out the difference between the `vte` package an `gtk-sourceview`.  It turns out that `gtk-sourceview` adds `gtk` to its `propagatedBuildInputs`, while `vte` does not.  I sent a [PR](https://github.com/NixOS/nixpkgs/pull/44803) fixing this.

In order to get `gi-vte` compiling correctly with Nix, the following three things need to be done:

1.  Merge in the PR that adds `gtk` to the `propagatedBuildInputs` of `vte`:

    https://github.com/NixOS/nixpkgs/pull/44803

2.  Fix up cabal2nix as discussed [above](https://github.com/NixOS/nixpkgs/pull/44529#discussion_r208072760).  (~~I haven't yet sent a PR to do this.~~ I created a PR for this: https://github.com/NixOS/cabal2nix/pull/368)

3.  Merge in this PR.  This PR removes `gi-vte` from `dont-distribute-packages` in `configuration-hackage2nix.yaml`.

    (Originally this PR also changed `pkgs/development/haskell-modules/configuration-nix.nix` to add some special overrides for `gi-vte`, but with the two other changes above, this should not be needed.)
