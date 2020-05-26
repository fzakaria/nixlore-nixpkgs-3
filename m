From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kicad: link through /lib and /share from kicad.base
Date: Tue, 26 May 2020 08:18:01 +0000
Message-ID: <88923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88923
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://discourse.nixos.org/t/7317
and #40835

###### Things done

- add a `kicad.py` attribute which is `toPythonModule kicad.base` (this yields the same as `kicad.base`, does it add context?)
  - change `python.pkgs.kicad` to point to that, add `python.pkgs.kicad-unstable`
- link through to `kicad.base`'s `/lib`
  - exposes the python bindings and some .so files
- link through to `kicad.base`'s `/share`
  - exposes some `.desktop` files, `MIME` info
    - and a whole bunch more stuff i'm not sure need to be
- bump `kicad-unstable` to the latest version

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88923
base-commit: 7adb91df59d6b024693c1278fdf5acfc498cbb40
