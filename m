From: "dirn" <dirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darling: 11b51fw -> 0.2019.8
Date: Fri, 01 Nov 2019 21:03:35 +0000
Message-ID: <72484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72484
X-GitHub-Login: dirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darling now has a release tag available on GitHub. This release includes
darlinghq/darling@c45e7204c7848729b89957f14ef1b3b742edb8af, a fix that
makes it possible to install on macOS. I'm not entirely sure why Darling
needs to be installed on macOS, but as long as it is, being able to
install it is important.

This will also switch from `fetchzip` to `fetchFromGitHub` which removes
a little of the overhead needed to install and clean up Darling.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72484
base-commit: 3df93dbe0e4aa4d0779a2c6ecbf925c59e77ec89
