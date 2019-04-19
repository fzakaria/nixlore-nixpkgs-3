From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-outdated: init at unstable-2019-04-13
Date: Fri, 19 Apr 2019 15:18:46 +0000
Message-ID: <59893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59893
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a pretty useful package for seeing what you can/should update with Cargo that currently can't be straight up installed unless you have `openssl` and `pkgconfig` available (and working, doesn't work on my machine).

**NOTE:** I have to install this from the latest commit on master right now as there is an issue with `Cargo.lock` not being correct, see [this PR](https://github.com/kbknapp/cargo-outdated/pull/159).

###### Things done
~~However, this package depends on #57017 as the generated `Cargo.lock` cannot be parsed by the old version of `cargo-vendor` in our repo. I'll update this once/if that is merged.~~ It's been merged and it builds fine.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59893
base-commit: 1b0f67dddd28073c26e16ba2e98a899e0c4c0e3c
