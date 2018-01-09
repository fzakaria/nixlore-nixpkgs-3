From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "gcc, binutils: Get rid of 32-bit ARM configure flag exception"
Date: Tue, 09 Jan 2018 09:46:22 +0000
Message-ID: <33641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33641
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0f5c80463176f7b146e8ef1943a3bbd61d4cbaf0 broke native `armv7l-linux` builds. @Ericson2314 understandably has his hands full, so in the meantime, I would like to un-wedge `armv7l-linux` until he has a chance to revisit this. It is currently not possible to build practically anything for that platform on `master` or on any of the `unstable` channels.

This reversion does not affect behavior on other platforms or for `armv7l-linux` cross-compiling, as far as I can tell.

I tested this on `master` by successfully building a Linux kernel and its dependencies.

###### Motivation for this change

Fixes #33403

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33641
base-commit: 3ffb4137d9223db922c3ecc5e2aa0e2095db9f5f
