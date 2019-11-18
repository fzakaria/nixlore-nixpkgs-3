From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Mon, 18 Nov 2019 10:39:27 +0000
Message-ID: <73443.c554958271@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554958271
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@complyue Thanks for the additional explanation.  I'm actually working at a machine-learning consultancy in Tokyo, so I applaud your effort to get more data-science-related tools for Haskell!

Let me make sure I understand what you're saying.

> nix-build and nix-env -iA already worked earlier, I was just stuck at cabal build and stack build.

Ah, okay, so you have a derivation that is working when you build it with `nix-build`, but it is failing to build when you do something like `nix-shell -p cabal-install -p ghc865ife` and try to build `hadui` with that `cabal` and `ghc`?

> my final goal is to allow a user to install hadui with a simple command like nix-env -iA hadui -f https://github.com/complyue/hadui/archive/0.1.0.0.tar.gz

I see.  So you want to provide a `default.nix` file in the root of your `hadui` repo, and have users be able to easily use `hadui-dev` by building that?

Is there anything I can help you with in debugging why this isn't work?  Is this the branch you are working from? https://github.com/complyue/hadui/tree/nix

---------------------------------------------------------------------------------------------------------------

> https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/make-package-set.nix#L302~L303

This is just an aside, but if you link directly to a commit (instead of a branch), GitHub will expand it into the code you're linking to.

For example,

`https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/make-package-set.nix#L302~L303`

just becomes

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/make-package-set.nix#L302~L303

but

`https://github.com/NixOS/nixpkgs/blob/66a9f39817c2054ad18d78063ae9a9d50d1f1ee3/pkgs/development/haskell-modules/make-package-set.nix#L302-L303`

becomes

https://github.com/NixOS/nixpkgs/blob/66a9f39817c2054ad18d78063ae9a9d50d1f1ee3/pkgs/development/haskell-modules/make-package-set.nix#L302-L303

------------------------------------------------------------------------------------------------------

As for your question, I believe `ghc` comes from 

https://github.com/NixOS/nixpkgs/blob/66a9f39817c2054ad18d78063ae9a9d50d1f1ee3/pkgs/development/haskell-modules/make-package-set.nix#L22-L23

which comes from

https://github.com/NixOS/nixpkgs/blob/66a9f39817c2054ad18d78063ae9a9d50d1f1ee3/pkgs/development/haskell-modules/default.nix#L17-L20

which comes from

https://github.com/NixOS/nixpkgs/blob/66a9f39817c2054ad18d78063ae9a9d50d1f1ee3/pkgs/development/haskell-modules/default.nix#L1-L10

which comes from

https://github.com/NixOS/nixpkgs/blob/66a9f39817c2054ad18d78063ae9a9d50d1f1ee3/pkgs/top-level/haskell-packages.nix#L113-L117

and should be able to be overridden.

If you're not cross-compiling, I don't think you should have to worry about the difference between `buildPackages.haskell` and the normal top-level `haskell`.
