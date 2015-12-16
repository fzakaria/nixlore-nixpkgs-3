From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Wed, 16 Dec 2015 12:36:57 +0000
Message-ID: <11750.c165093643@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165093643
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, awesome! Thank you!

Nitpicks:
- Descriptive commit messages and some comments (at least in the headers
  of files so that people would get the idea what they're looking at)
  there would be nice to have.
- `pkgs/applications/editors/emacs-modes/*.nix` files beg to be
  rewritten into special cases of a single generic thing.
- With `pkgs: with pkgs;` in their headers it's hard to tell what do
  they actually depend on, isn't it just `lib`?

And the main questions:
- How does one to override `emacs` with this?
- You override package sets with each other, but wouldn't it make sense
  to allow the access to all the sets?

I mean, it seems to me that we should move `elpaPackages`,
`melpaStablePackages` and `melpaPackages` into a kind of
`emacsPackagesNgGen` so that they get their `emacs` from it, e.g.:

  # this is modelled after Haskell's GHC versions a little
  emacsPackageSetsGen =  emacs: {
    inherit emacs; # ! I think it should just go here, instead of being an argument for everything else

```
nix = callPackage ./emacs-packages.nix { ... };
elpa = { ... };
melpa-stable = { ... };
melpa = { ... };
```

  };

  emacsPackageSets = emacsPackageSetsGen emacs;

  # All this does is generate a single (preferably, consistent) package
  # set. It can be inlined and beta-reduced into the next definition,
  # but maybe it has it's own uses. Probably not.
  emacsPackagesNgGen = sets: ... all the default override business goes here ...;

  emacsPackagesNg = emacsPackagesNgGen emacsPackageSets;

  emacsWithPackagesGen = eset: ... something something eset something ... ;

  # The main thing
  emacsWithPackages = emacsWithPackagesGen emacsPackagesNg;

which has a nice side effect that you can get different `emacs` configs
(e.g. "all-stable", "all-unstable") with a single expression using
`emacsWithPackages` by overriding that `eset` thing. E.g. we can
actually provide some with nixpkgs:

  # The same comment applies
  emacsPackagesUnstableNgGen = sets: ... all the override business goes here, but in reverse order ...;

  emacsPackagesUnstableNg = emacsPackagesUnstableNgGen emacsPackageSets;

  emacsWithUnstablePackages = emacsWithPackagesGen emacsPackagesUnstableNg;

and overriding `emacs` globally would be as easy as overriding either
`emacs` derivation or `emacsPackageSets`.

Also, maybe we should rename `*Gen` into `*Fun`, since that seems to be
much more frequent convention now.
