From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Update HDF5 and add option to compile Fortran2003 interface
Date: Fri, 17 Nov 2017 22:34:45 +0000
Message-ID: <31781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31781
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The HDF5 package is updated from 1.8.18 to 1.10.1, as recommended on the [HDF5 group website](https://www.hdfgroup.org/downloads/hdf5/).
In addition, the possibility to compile the Fortran2003 interface is exposed _via_ the `fortran2003` option for the 1.8.19 version of the package.

###### Things done

- [x] Add a `hdf5_1_8`, updated from 1.8.18 to 1.8.19, to still provide the older version of HDF5.
- [x] Add a `fortran2003` option to `hdf5_1_8`. This allows compiling the Fortran2003 bindings, by passing `--enable-fortran2003` to the configure script. This option was removed from 1.10.1, for which `--enable-fortran` suffices to get the newer bindings compiled.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31781
base-commit: cef1abbd884dd7ad72c2a1375d34528015825ae9
