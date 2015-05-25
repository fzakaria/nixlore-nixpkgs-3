From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Emacs Packages
Date: Mon, 25 May 2015 23:23:45 +0000
Message-ID: <7986.c105333988@nixpkgs.nixlore.dev>
In-Reply-To: <7986@nixpkgs.nixlore.dev>
References: <7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7986#issuecomment-105333988
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I don't oppose the idea, but this is too radical yet.
- a2fa94289c90ff81e77dfd943f51057d74c7803a is absolutely okay.
- 14c350791775d0cbf605fa73cf09e1936ee8f586 does too much at once. It will conflict with every single change to `emacs-packages.nix` in master. It is hard to write a nice structured list of problems for a unstructed blob, but I will try.

Here it goes.
- Even if it does not remove any package, did you try to build and run all of those that migrated? Currently even (kinda old) `emacsPackages` is not a subset of (kinda new) `emacsPackagesNg` (and vice versa) because when we did that I felt like I lacked expertise to use (that is, test) even half of `emacsPackages`. And people will get angry when their favorite package disappears or breaks.
- Builders like `melpaPackage` and `elpaPackage` should live in their own files in `bulid-support`. They are big enough for this.
- `defaultOverrides` part is ugly. I think we should strive for a design similar to `python-packages.nix` and `python-packages-generated.nix` or even `haskellPackagesNg` with it's per-compiler config (because it would be nice to support various Emacs versions and XEmacs).
- The following pattern is ugly and useless:

```
  ghc-mod =
     let drv = { mkDerivation, ghc-mod, stdenv }:
        mkDerivation rec { ... };
     in callPackage drv { ... };
```

Why generate a function and then use `callPackage` when you can reference all the dependencies directly with self/super trick?
- Preferably, one should generalize `melpaBuild` with that awesome `build-package-from-recipe` thing. There's basically one word difference between the files, why copy-paste?
- Is there a good reason why is that huge json is split into `packages` and `recipes` inside? This will make things complicated on updates, because every packages update in that json will be split into two patch hunks and commits will get unreadable.
- Why do you have that huge json with recipes and then `melpaPackage` does `fetchurl` for a recipe again? That is, what is the point of `fetchurl`ing recipes (which will generate files in nix store) when the size of a typical recipe is not much different from the size of its hash?
- Maybe I'm outdated, but the last time I tried `nyan-mode` actually needed that patch to work correctly on NixOS.
- Are you sure you want to be a maintainer of all the MELPA in nixpkgs?

Constructively, i.e. "what I would do with this if I were the author of this and were to ignore the whole XEmacs problem for now":
- Leave a2fa94289c90ff81e77dfd943f51057d74c7803a as is.
- Split 14c350791775d0cbf605fa73cf09e1936ee8f586 into pieces:
  - Generalize `melpaBuild` with the recipe thingy leaving the change to `melpa2nix.el` as is.
  - Make `melpaPackage` and `elpaPackage` live in their own file(s) in `build-support/emacs`.
  - Generate a huge json with the package description and recipe combined in a single json node.
  - let autoMELPAPackages = map thru that json applying `melpaPackage` or whatnot, generating that huge attrset of packages. Preferably without any `fetchurl`ing there.
  - Tie the recursive knot between `emacs-packages.nix` (making the hand-written part take priority) making that change as small as possible (i.e. why change the indent of the whole file when one needs to add a couple of new functions there).
  - Remove the hand-written duplicates I'm able to test from `emacs-packages.nix`.
  - Move hand-written stuff from the old `emacsPackages` to `emacs-packages.nix` without changing anything. Remove the hand-written duplicates I'm able to test from `emacs-packages.nix` again.
  - Only then rename `emacsPackagesNg` to `emacsPackages`.

Note that duplicates should actually be duplicates, version number difference may make a lot of difference.
