From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] [WIP] find Haskell dependencies during evaluation rather than at run-time
Date: Thu, 19 Jul 2018 09:17:22 +0000
Message-ID: <43804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43804
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change means that Haskell packages no longer need to be visible to the generic Nix builder, i.e. we no longer list them in `buildInputs`.

To see what has changes, run `diff -ub generic-builder.nix generic-builder-static.nix`. I kept the old builder in place for all non-ghc-8.4.x package sets so that I don't have to re-build the compiler every time I change the code.

Things left to do:

- [ ] Make sure https://hydra.nixos.org/jobset/nixpkgs/haskell-updates shows no massive regressions relative to [evaluation 1469757](https://hydra.nixos.org/eval/1469757).
- [ ] Drop the `--disable-optimization` flag.
- [ ] It at all possible, don't add Haskell packages to `$PATH` (unless they are listed as a build tool).
- [ ] Fix the currently commented-out code for handling `setupHaskellDepends` et al.
- [ ] Make `generic-builder-static.nix` the default builder for all package sets.
- [x] Cope with system libraries that are split into multiple outputs.
- [ ] Which Nix output is supposed to have Darwin frameworks? `lib`? `dev`?
- [ ] `haskellPackages.libX11` runs a configure script that is blissfully unaware of the configured `--extra-include-dirs` and therefore can't find the necessary libraries. Is there a way to pass those flags on from Cabal to the configure script?

Ping @Ericson2314, @angerman, @domenkozar, @nh2.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43804
base-commit: 65d209811a8886485c67e4b842f3a1e29b521da1
