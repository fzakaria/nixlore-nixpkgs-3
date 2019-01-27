From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Fix firefox sync-server
Date: Sun, 27 Jan 2019 23:16:40 +0000
Message-ID: <54739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The nixos `syncserver` module was broken, this PR fixes it by rolling back a dependency. `serversyncstorage` requires `cornice` v0.17 and does not work with any later version.
Based on https://github.com/NixOS/nixpkgs/pull/52654.
I have tested it in production and it seems to work well.
Fixes https://github.com/NixOS/nixpkgs/issues/38830.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54739
base-commit: 3106cbe8c3874fbe3aa0af8e06a417d9c58ffcdc
