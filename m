From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sqlalchemy: define sqlalchemy_1_0 attribute
Date: Mon, 25 Apr 2016 21:24:59 +0000
Message-ID: <14988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14988
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For other packages where we have multiple versions (numpy, scipy, etc), we name the actual `buildPythonPackage` call with the version, and for the "default" version we point it at one of those versions. This applies the same rule to `sqlalchemy`, and also restores a previous interface (as it used to be the case that `pythonPackages.sqlalchemy_1_0` was a valid attribute path)
###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-sandbox true` or [nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14988
base-commit: 4c0f379fc96003c3d3ec3a2b09ea157cee10db0c
