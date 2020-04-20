From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] edk2: Support build on macOS
Date: Mon, 20 Apr 2020 07:58:17 +0000
Message-ID: <85603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Booting qemu tests with OVMF firmware on macOS requires the firmware files provided by these packages. With this change, the package builds out of the box. My first attempt was to use clang everywhere, but unfortunately, there are some [assumptions](https://github.com/tianocore/edk2/blob/master/BaseTools/Source/C/Makefiles/header.makefile#L70) in the edk2 build system that caused the clang build on Linux to fail.

*Note*: There seems to be an issue with temporary directories (AF_UNIX path name too long) on macOS, I had to run `TMPDIR=/tmp nix-build default.nix -A OVMF` .

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85603
base-commit: d79c2dd4d4772c26ee95c4980764b56a5e46e4aa
