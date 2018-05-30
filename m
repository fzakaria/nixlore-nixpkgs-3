From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] consul: 0.9.3 -> 1.0.6; also upgrade python-consul...
Date: Wed, 30 May 2018 02:18:54 +0000
Message-ID: <41243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41243
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... to a version that can handle Consul >= 1.0.

See https://github.com/NixOS/nixpkgs/pull/35602#issuecomment-368486246

Upgrading consul also requires upgrading the Ruby deps, see
https://github.com/NixOS/nixpkgs/pull/41239#issuecomment-393000879

Also add instructions on how to do that, and a small patch
to improve the error message when it is forgotten.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is intended to replace and improve upon PRs #35602 and #41239.

First check with their corresponding authors that they agree, then merge this one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41243
base-commit: 8edccd928e883e2b3ef5cac49d4398c561c36701
