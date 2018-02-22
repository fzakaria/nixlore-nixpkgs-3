From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trezor: Add pyblake2, click, libusb1 and ecdsa as propagatedBuildInput
Date: Thu, 22 Feb 2018 10:18:29 +0000
Message-ID: <35328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35328
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/trezor/python-trezor/commits/master/setup.py added lots of dependencies since 0.7.x, which didn't get included in the recent version bump https://github.com/NixOS/nixpkgs/commit/38116c692c748f9975333ca9f7d6754f81541475

###### Things done
Build and run bin/trezorctl successfully.
Note that electrum is still broken, and would require a new release after this commit https://github.com/spesmilo/electrum/pull/3621

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35328
base-commit: 1c67ee4ff6b3b0b500197713631e5dce5bbbce06
