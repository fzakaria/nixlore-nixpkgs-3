From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] betaflight: init at 3.2.3
Date: Wed, 03 Jan 2018 03:11:17 +0000
Message-ID: <33365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33365
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This derivation builds the firmware for as many targets as possible as `.hex` files in `result/`(should they be placed in some subdirectory?). The tool used to flash this is a chrome plugin, which I may add a derivation for later, but for now is available in the Google chrome web store.

I wasn't able to test it, but this may build okay on windows, so possibly, `meta.platforms` should be changed to `x86`.

Maybe this should go in a directory other than `pkgs/development/stm32`? I have plans to add other branches of flight-controller firmware into there.

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested flashing a target in ./result/*.hex
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33365
base-commit: 05204ddfe49c92c4785d3ff4f0582c44e969e6a9
