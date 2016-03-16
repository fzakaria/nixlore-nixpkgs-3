From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openmpi: added infiniband support (ibverbs)
Date: Wed, 16 Mar 2016 17:48:16 +0000
Message-ID: <13967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13967
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #<insert id>

cc @mornfall

_Please note, that points are not mandatory, but rather desired._

For the efficient use of openmpi on an HPC platform, one needs the infiniband support which is provided by libibverbs.

Tested with:
```
bzizou@killeen:~/nixpkgs$ ompi_info |grep openib
                 MCA btl: openib (MCA v2.0.0, API v2.0.0, Component v1.10.1)
```
Also tested with a ping/pong c++ application and Gromacs (after also patching the libibverbs package to support some drivers, pull request is coming)

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13967
base-commit: d0a1a8bf478201a5de9eb1a15ba9b9b507a6500e
