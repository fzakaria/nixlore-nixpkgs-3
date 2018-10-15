From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.cryptonite: fix for aarch64 and re-enable tests
Date: Mon, 15 Oct 2018 21:23:50 +0000
Message-ID: <48485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48485
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`cryptonite` has been `dontCheck` for nearly 3 years:

https://github.com/NixOS/nixpkgs/commit/358db2a22c03570e14bde625b9067c6ac36e95e3

but the test failures that led to that nixpkgs commit were fixed upstream around the same time:

https://github.com/haskell-crypto/cryptonite/issues/28

The first patch in this series re-enables tests for `cryptonite`.

Meanwhile, `cryptonite-0.25` has a bug on `aarch64` that was not caught because the tests are disabled. It only manifested in test failures on that arch in `tls`. The fix for this issue has been committed upstream, but no release has been made since, so the second patch in this series cherry-picks the commit from `cryptonite` upstream for `aarch64`. The fix is guarded by a check for that architecture, so it does not impact other architectures.

As an aside, a package like `cryptonite` seems like a very dangerous one to leave `dontCheck` for so long. Probably there should be some way to revisit, from time to time, packages whose tests have been disabled. One idea would be to run an occasional Hydra build where `dontCheck` is a no-op.

/cc @srhb

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48485
base-commit: a2294088021a836b26be0a0916098ea0e4a02088
