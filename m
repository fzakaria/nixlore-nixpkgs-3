From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: SHELL being prepended to makeFlags everytime buildPhase is called
Date: Sun, 23 Jul 2017 03:34:23 +0000
Message-ID: <27533.c317226329@nixpkgs.nixlore.dev>
In-Reply-To: <27533@nixpkgs.nixlore.dev>
References: <27533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27533#issuecomment-317226329
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented an abstraction of `make` [here](https://github.com/Infinisil/nixpkgs/commit/c0b82dd74a5e0e2c51b738639d4647b94f3ec244). A side-effect of how I did it is that now all phases use the same set of make flags, that is a `SHELL=$SHELL` flag, parallel flags, `makeFlags` and makefile flag, some of which were not present in all phases before (notably `distPhase`). Also I changed it so that all make flags are now echoed (I don't know why this wasn't done before).

I also did an alternative version [here](https://github.com/Infinisil/nixpkgs/commit/afa29c636f6cc8a3734f291fac9f4783b62ff5d2) where I'm using indirect expansion to get a better abstraction. The disadvantage is that if one was to search the source for e.g. `buildFlags` they wouldn't find anything.

Note that I didn't thoroughly test this change yet (it takes forever to rebuild everything), but `nix-build -A hello` does not error in the first 5 minutes.
