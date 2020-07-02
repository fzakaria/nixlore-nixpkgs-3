From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 02 Jul 2020 12:58:49 +0000
Message-ID: <43795.c652990435@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-652990435
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I recently managed to build a local haskell program statically with the plain `nixpkgs`’s `pkgMusl` and setting [...] no need to pull in https://github.com/nh2/static-haskell-nix anymore! Thanks for upstreaming whatever led to this state. :-)

@nomeata I like the enthusiasm but this was essentially possible since 2018 :)

The snippet you are showing is basiscally static-haskell-nix's initial commit, and what's linked in the README section [_Building a minimal example (don't use this in practice)_](https://github.com/nh2/static-haskell-nix/tree/dbce18f4808d27f6a51ce31585078b49c86bd2b5#building-a-minimal-example-dont-use-this-in-practice) linking to [this `default.nix`](https://github.com/nh2/static-haskell-nix/blob/dbce18f4808d27f6a51ce31585078b49c86bd2b5/default.nix#L25-L30) override of  `configureFlags` that builds a simple `scotty` app, also with `pkgsMusl` against upstream nixpkgs.

So for very simple Haskell packages, that always worked. This is because they do not pull in native/C dependencies that lack `.a` files; providing those is what static-haskell-nix does, and why it's needed for real-world projects. (And moving more of those fixes from its repo into nixpkgs is an onvoing effort.)

You are right though in a sense because it didn't work _continuously_ since 2018, e.g. #85924 and other changes broke it for a while.
