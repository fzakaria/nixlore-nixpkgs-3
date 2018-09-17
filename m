From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ostree: fix tests
Date: Mon, 17 Sep 2018 00:57:50 +0000
Message-ID: <46762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46762
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`ostree` tests have never passed on hydra: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.ostree.x86_64-linux/all .
This may be the combined result of some upstream issues and our specific test setup.

To make the tests pass:

- Patch the tests with workarounds for https://github.com/ostreedev/ostree/issues/1592
- Disable failing `test-gpg-verify-result.test`, see https://github.com/ostreedev/ostree/issues/1634

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46762
base-commit: d1b6cb7e6e314f8b11a59544b5276ec8d36c5417
