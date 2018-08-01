From: "kindaro" <kindaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zlib headers are not linked in ~/.nix-profile/include.
Date: Wed, 01 Aug 2018 11:59:18 +0000
Message-ID: <44144.c409550319@nixpkgs.nixlore.dev>
In-Reply-To: <44144@nixpkgs.nixlore.dev>
References: <44144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44144#issuecomment-409550319
X-GitHub-Login: kindaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thank you for clarifying. I think I was misled by the following passage from the [NixOS wiki][1] _(also linked to in my initial post)_:

> With Nix, you can install the needed development tools into your profile (gcc-wrapper, gnumake), and the dependencies for the source you want to build (libpng, qt, ...). Once that done, set the environment variables (for gcc): `CPATH=~/.nix-profile/include; LIBRARY_PATH=~/.nix-profile/lib; QTDIR=~/nix-profile`... And then you should get your build running.

From reading this section, I had had the impression that I could install `zlib` and `cabal`, set the environment variables as advised and everything will be prepared for building things. _(Otherwise, what is the point of setting the environment variable `CPATH`?)_ I do not think this problem is specific to Haskell, since the headers missing are C headers from `zlib` _(and not, for example, `ghc`'s type checker's output)_ and the error is reported by `ld` _(and Cabal faithfully passes it to the terminal if set to be verbose)_. In fact, Haskell packages that do not require C libraries build just fine with this set-up.

So, is it possible that there is inconsistency between what is written in the wiki and what is actually happening?

[1]: https://nixos.wiki/wiki/Nix_vs._Linux_Standard_Base
