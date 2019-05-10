From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cfitsio: 3.430 -> 3.450
Date: Fri, 10 May 2019 16:18:46 +0000
Message-ID: <61242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61242
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Update cfits version from 3.430 to 3.450. Please also note that this update contains security fixes made in 3.440 ([ChangeLog](https://heasarc.gsfc.nasa.gov/FTP/software/fitsio/c/docs/changes.txt)).
- Switch src.url to use https (HEASARC will disable FTP as of September 2019, https://heasarc.gsfc.nasa.gov/docs/FTPWarning.html).
- Added optional bzip2 support in derivation (enabled by default as suggested by @c0bw3b).

###### Changes from Review
- ~~This also includes a fixup of the `cfitsio.pc` file to point to the store path of the bzip2 libraries.~~ Not needed if bzip2.out is used instead.
- Enabled bzip2 support by default.
- Minor cleanup.
- Added myself as maintainer.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (CentOS 7.4)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] *Tested compilation of all pkgs that depend on this change manually
- [x] Tested compilation with bzip support enabled and manually inspected libraries and pc-file.
- [x] **Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
---
\* I had to manually build some packages due to error cloning builder process (I'm running single user on CentOS without sandboxing).
\** Tested to load fits files with giv

Built ok:
- cfitsio
- gimpPlugins.ufraw
- ufraw
- indilib
- gildas
- gimp-with-plugins
- giv

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61242
base-commit: 08506c8eff1dbaabb33207e7dae0b4272b6d15f5
