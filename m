From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.haskell.compiler.ghc883 is broken (bootstrap with ghc865-binary fails)
Date: Sun, 07 Jun 2020 19:35:41 +0000
Message-ID: <85924.c640268583@nixpkgs.nixlore.dev>
In-Reply-To: <85924@nixpkgs.nixlore.dev>
References: <85924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85924#issuecomment-640268583
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collecting some info for myself:

* The `ncurses-abi-compat` derivation @bgamari refers to (called rather `ncurses-*-abi5-compat` in the issue description) is https://github.com/NixOS/nixpkgs/blob/09b137a0576d1d2113618fbdb76c1b2b2b0077dc/pkgs/development/libraries/ncurses/default.nix#L18

Question:

@bgamari Do you know what a fix could look like? Instead of a symlink, should it be a copy of the `.so` file, on which `patchelf --replace-needed` is subsequently run, as shown in your link? If yes, should that happen unconditionally or only for `abiVersion == "5"`?

I don't know anything about the ncurses 5->6 switch, so I have no idea why this sophisticated mechanism is there in the first place.
