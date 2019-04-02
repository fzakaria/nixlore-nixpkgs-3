From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] haskell-generic-builder: Add option to disable library-for-ghci
Date: Tue, 02 Apr 2019 06:43:41 +0000
Message-ID: <58743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58743
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds an option to the Haskell generic-builder that can be used to disable the `library-for-ghci` option passed to `Setup configure`.

By default, the Haskell generic-buider enables `library-for-ghci`.  This causes `Setup build` to build an additional `HSfoo*.o` file.

It looks like this `--enable-library-for-ghci` flag was added in https://github.com/NixOS/nixpkgs/commit/d7beae33dc4184f22865b4e7a8d42b3e7b5e225d, but there doesn't seem to be any explanation of why it was added.

I'm seeing a problem when trying to use [`doctest`](https://github.com/sol/doctest) to test a Haskell package:

https://github.com/cdepillabout/termonad/issues/15

`doctest` uses the GHCi API to load each module in your package into GHCi, and then run tests written in your Haddocks.  I'm seeing a problem using `doctest` to load files that require `TemplateHaskell`.

It looks like what happens is that in order for GHCi to typecheck and load the modules in a given package, it needs to byte-compile the TemplateHaskell splices.  In order to do this, it needs to load all the required dependency packages.  For some reason, when libraries have been compiled with `--enable-library-for-ghci`, this takes an extremely long time.  The Termonad example from above takes about 3 hours to run `doctest`, even though running it through `stack` or `cabal` just takes a few seconds.

I'm not sure why it takes so long to load libraries when using `--enable-library-for-ghci`, but I have confirmed that using `--disable-library-for-ghci` only takes a few seconds.

We're seeing this at work with our own Haskell packages, so we'd really like an easy way to work around this.  I'd also like to backport this change to 19.03, since that is what we're using at work.

This PR adds an option to disable `library-for-ghci` for the Haskell generic-builder.

Pinging @peti.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58743
base-commit: 1da98bb281af92d69e78902c024a03ef2cc40138
