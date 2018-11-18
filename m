From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eigen3_3: fix EIGEN3_INCLUDE_DIR location
Date: Sun, 18 Nov 2018 21:14:04 +0000
Message-ID: <50628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50628
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Eigen assumes that `CMAKE_INSTALL_INCLUDEDIR` is a path relative to `CMAKE_INSTALL_PREFIX` (typically `include`), but CMake supports it being an absolute path, which is the case in Nixpkgs. This resulted in `EIGEN3_INCLUDE_DIR` being set to `/nix/store/…eigen…//nix/store/…eigen…/include/eigen3`.

`GNUInstallDirs_get_absolute_install_dir` requires CMake 3.7.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50628
base-commit: 80ddfb660624c92063be041c7a9929042e31fd1f
