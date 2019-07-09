From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cfitsio: 3.450 -> 3.47
Date: Tue, 09 Jul 2019 09:11:25 +0000
Message-ID: <64474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64474
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Update to latest release, skipping 3.460. See also [changelog](https://heasarc.gsfc.nasa.gov/FTP/software/fitsio/c/docs/changes.txt).

###### Things done
- Use version number without trailing '0'
- Disable format hardening since it broke the build.
- Remove the now obsolete (from what I understand) patch `darwin-curl-config.patch` (I need help testing this on Darwin).
---
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested on CentOS 7.4:
- [x] cfitsio
- [ ] ~~ufraw~~ (currently broken on master)
- [x] indilib
- [x] gildas
- [x] giv (manual testing by loading fits-files)

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64474
base-commit: b1fc8e24a29376af830b7caf4a0838f4d9fe902f
