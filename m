From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libibverbs: added mlx4 and mthca userspace driver plugins
Date: Wed, 16 Mar 2016 17:53:38 +0000
Message-ID: <13968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13968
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
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #<insert id>

cc @wkennington

_Please note, that points are not mandatory, but rather desired._

---

Tested with 2 openmpi applications (a ping/pong in c++ and GromacsMpi) on an HPC cluster with mlx4 interfaces (BullX host)
It should be possible to add other driver plugins, but I'm only able to test mlx4 and mthca.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13968
base-commit: 8e3a1a8d3e28919ede14ec06cc00df6dade139fb
