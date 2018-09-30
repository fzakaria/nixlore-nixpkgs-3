From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Sun, 30 Sep 2018 00:40:52 +0000
Message-ID: <46453.c425684625@nixpkgs.nixlore.dev>
In-Reply-To: <46453@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#issuecomment-425684625
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this myself successfully on my [nixbot](https://github.com/infinisil/nixbot) consisting of two subprojects, and just running `nix-shell -E 'with import ~/src/nixpkgs {}; haskellPackages.xmonad.env.overrideAttrs (old: { buildInputs = old.buildInputs or [] ++ [ haskellPackages.cabal-install ]; })'` and running `cabal build` in xmonad's master revision.

Unrelated: I think `cabal-install` should be included as a `buildInput`/`nativeBuildInput` in all `.env`'s, it's annoying to always have to override it.
