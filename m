From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3blocks: unstable-2019-02-07 -> 1.5
Date: Thu, 21 Nov 2019 09:19:55 +0000
Message-ID: <73855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73855
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package upgrade.
Note that upstream has two commits tagged with "1.5": https://github.com/vivien/i3blocks/commit/3417602a2d8322bc866861297f535e1ef80b8cb0 and https://github.com/vivien/i3blocks/commit/737994c19d12d85258ff5ecb1cf0f510ecf7c245, but 3417602 seems to be used in releases.

pkg-config is needed for PKG_CHECK_MODULES in configure.ac, see https://github.com/vivien/i3blocks/commit/e1a4007084b1d131016762d9a61c4dd802b7111b.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73855
base-commit: 6cffb5072f9ad20d3ddaa54469d9b38f8720291c
