From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.dateparser: switch to parameterized and thereby fix Hydra test
Date: Mon, 05 Feb 2018 23:56:18 +0000
Message-ID: <34643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34643
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
nose-parameterized is deprecated and yields a warning.
This fixes a failing Hydra test: https://hydra.nixos.org/build/68773666

The relevant upstream PR (https://github.com/scrapinghub/dateparser/pull/381) can't be used for `fetchpatch`. The codebase seems to have changed too much in the meantime.

See also https://github.com/NixOS/nixpkgs/pull/34589.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34643
base-commit: a9268dd694c27700c78b2f14136493a935b738aa
