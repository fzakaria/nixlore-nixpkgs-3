From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix buildStackProject in nix-build
Date: Wed, 04 Oct 2017 02:55:30 +0000
Message-ID: <30072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30072
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It seems that `haskell.lib.buildStackProject` never really worked for `nix-build`, as it wouldn't have even had `stack` in the `PATH`. The primary usage of `buildStackProject` has always been to provide a `nix-shell` environment that Stack can use for its nix integration, but I see no reason that it can't also be used to perform a Stack build in Nix.

This PR adds `stack` to the `buildInputs`, and correctly passes the arguments it expects when used with nix integration. The behavior in `nix-shell` is unchanged, thus leaving the user interface for stack's nix integration the same.

EDIT: I also removed `preferLocalBuild` from the resulting derivation. It is unclear to me why that was there in the first place. If we ever create a top level package in `all-packages` using this, would we not want that cached? I suspect it was that way because `nix-build` didn't previously matter for these derivations.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30072
base-commit: 1f2d1ac92b4be88fceb64b4a0eee4847ce987826
