From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zoom-us: set qt plugin paths in wrapper
Date: Sat, 07 Jul 2018 21:06:42 +0000
Message-ID: <43149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43149
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Set `QT_QPA_PLATFORM_PLUGIN_PATH` and `QT_PLUGIN_PATH` in the wrapper script to address https://github.com/NixOS/nixpkgs/pull/42922#issuecomment-403212690.

Remove `procps` and `pciutils` from `buildInputs` to address https://github.com/NixOS/nixpkgs/pull/42922#pullrequestreview-135203500.

Add myself to maintainers to address https://github.com/NixOS/nixpkgs/pull/42742#issuecomment-403212248.

cc maintainers: @danbst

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43149
base-commit: 129f94fb38787ef866805e0f38e4b5df8050c20c
