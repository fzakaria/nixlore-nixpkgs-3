From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bash,texinfo: turn interactive versions into passthrus
Date: Mon, 06 Aug 2018 10:50:18 +0000
Message-ID: <44521.c410668857@nixpkgs.nixlore.dev>
In-Reply-To: <44521@nixpkgs.nixlore.dev>
References: <44521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44521#issuecomment-410668857
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as the old names (```bashInteractive```) are going to be broken, maybe it is time to invent a more precise name which would not need to be explained? > ```bash.withNcurses``` ?

The problem with `bash.withNcurses` is that it's too specific. As I said in the OP, I want FHS environments and such to select `.interactive` when it's available automatically.

I.e.

- you put `Y` into nativeBuildInputs -> you get `Y.bin/Y.out` (`getBin`)
- you put `Y` into systemPackages    -> you get `Y.interactive/Y.out` (`getInteractive`)
- you can get others by asking for them specifically, e.g. with `Y.out` in `systemPackages`

Using some variant of the `self` trick to provide packages with useful overrides as passthrus may be a good idea, though. If we want users to use attr names, then grouping package variants under the main package makes sense to me. Like `emacs.nox`, `git.full`, etc.

I would make a cleaner mechanism for it, though. Like we can make `callPackage` to supply `self` and `.override` override it, or something. Then most of this hackery wouldn't be needed.

ATM, however, this `let self` hackery is needed or else `texinfo` and `bash` will be rebuilt multiple times in for the `stdenv`, these packages are kinda special.
