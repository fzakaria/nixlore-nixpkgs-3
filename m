From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pyscard: fix darwin build, remove pcsc library mixing
Date: Sat, 20 Jul 2019 12:36:17 +0000
Message-ID: <65163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65163
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be built against a single version of PCSC: either the one
from pcsclite, or the one from Apple's PCSC framework.

###### Motivation for this change

Fix [failing Darwin build][]. I didn't find the exact cause, but eliminating the library mixing seems sufficient.

Tested with python2 and python3 on macOS and Linux with an "OMNIKEY CardMan 1021" talking to Aventra myEIDs.

[failing Darwin build]: https://hydra.nixos.org/job/nixpkgs/trunk/python37Packages.pyscard.x86_64-darwin

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65163
base-commit: 30920fbf691e65a9dc1f21b1bfc58c636245a72e
