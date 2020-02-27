From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: split into a lightweight version and a wrapper
Date: Thu, 27 Feb 2020 00:41:09 +0000
Message-ID: <81125.r365345224@nixpkgs.nixlore.dev>
In-Reply-To: <81125@nixpkgs.nixlore.dev>
References: <81125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81125#pullrequestreview-365345224
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you make this target the `haskell-updates` branch instead of `master`?

This seems reasonable to me except for the following three things:

- There was probably a reason @peti set `cabal2nix` to use ghc881 instead of ghc865.  That said, `haskell-updates` is switching to ghc882, so maybe this doesn't matter.
- `cabal2nix-unwrapped` probably shouldn't be exposed at the top level.
- `symlinkJoin` is probably not the right thing to use here, since you're not joining a bunch of derivations.  Although, I dunno, maybe its easier than using the normal `stdenv.mkDerivation`.
