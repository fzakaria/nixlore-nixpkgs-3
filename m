From: "nschoe" <nschoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] st: copy config file in 'prePatch' instead of 'preBuild'
Date: Sun, 12 Apr 2020 07:32:53 +0000
Message-ID: <85055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85055
X-GitHub-Login: nschoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch phase runs after the build phase. Which means than when
using an override to override both `conf` and `patches` to provide
a custom config file and apply some patches, it doesn't work:
- first the patches applied (optionally changing `config.def.h`)
- then `preBuild` is run which overrides `config.def.h` with the user
supplied one (effectively cancelling previously applied patches)

By copying the config file in the `prePatch` phase instead, changes
are kept and applied in order.

This is my first ever contribution to nixpkgs, so I hope I'm not mistaken.

cc @andsild

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85055
base-commit: 29eddfc36d720dcc4822581175217543b387b1e8
