From: "bennylb" <bennylb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inkscape: add scour as optional dependency
Date: Thu, 08 Nov 2018 13:41:22 +0000
Message-ID: <49903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49903
X-GitHub-Login: bennylb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Inkscape has an option to export to an optimised svg. To do this it requires [scour](http://www.codedread.com/scour/). This PR adds scour as an optional dependency.

###### Things done

Added:

- `pythonPackages.scour`
- scour to `python-packages.nix`
- `scourSupport` option to `inkscape/default.nix` arguments
- Myself to `maintainers-list.nix`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/49903
base-commit: ffa75ae405839dec9971938f50b48c445a388696
