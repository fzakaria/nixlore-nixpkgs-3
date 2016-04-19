From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] numpy/scipy/sqlalchemy: allow defaultversions to be configured
Date: Tue, 19 Apr 2016 19:52:57 +0000
Message-ID: <14833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14833
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows a user to configure at top-level the default versions of numpy, scipy and sqlalchemy. All three are commonly-used libraries, and a package that uses them might also depend on other packages which also use these libraries, in which case the versions must match. This change preserves the existing default versions, while allowing users to configure their own defaults if they need to.

I also added (back) in versions 1.9 of numpy and 0.9 of sqlalchemy.
###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14833
base-commit: f9e5eccb13ffbbac3381cfa85ffd1748d3dacd77
