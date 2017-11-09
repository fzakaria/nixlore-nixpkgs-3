From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Stdenv setup: Process dependencies before dependents
Date: Thu, 09 Nov 2017 01:20:29 +0000
Message-ID: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is intended to be reviewed commit-by-commit.

This does 2 things

1. Change the dependency order. Before, we did the current node before children, now we do the children before current node. Were dependencies forming a tree, this would simply be the inverse traversal, but since they in fact form a DAG, it's a bit more subtle. The opposite of the new invariant "dependencies before dependents" wasn't true: dependents weren't always processed first because it was possible that a dependency was already visited via another dependent.

   This is an observable change because the processing we are doing does not commute: arbitrary bash setup hooks certainly don't, and `PATH` concatenation doesn't either. I do think having this invariant is valuable, though, and rely on it to simplify cc-wrapper's setup hook.

2. Cyclic dependencies are now an error.  Yes, they are only possible in absurd cases, but possible nonetheless:
   ```
   └── /nix/store/asdfasdfasdf-foobar/
       ├── foo
       │   └── nix-support
       │       └── propagated-build-inputs = /nix/store/asdfasdfasdf-foobar/bar
       └── bar
           └── nix-support
               └── propagated-build-inputs = /nix/store/asdfasdfasdf-foobar/foo
   ```
   (`foo` and `bar` are cyclic). The old algo would silently work with this; the new one would naively diverge, so I made it error out instead as such a thing should never be intended. But if we agree this shouldn't happen in practice so infinite recursion is a good enough error, I can simplify things

###### Things done

~~Hoping to merge this **Monday 2017-11-13** at the latest :). Thanks!~~

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built stdenv on platform(s)
   - [ ] NixOS -- latest in progress, see nixborg build
   - [ ] macOS -- latest in progress
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---------

CC @bgamari

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31414
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
