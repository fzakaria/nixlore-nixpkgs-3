From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openmpi: Remove libibverbs on unsupported platforms
Date: Sat, 23 Jul 2016 09:31:44 +0000
Message-ID: <17200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17200
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The infiniband library `libibverbs` is only supported on Linux and FreeBSD, but `openmpi` can be used without it on darwin or other platforms. So I remove this dependency on unsupported platforms.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The libibverbs package is only available on Linux and FreeBSD, but
openmpi can be used without it on platforms that don't support it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17200
base-commit: 97c0bb6eb3d4c32949684f991b825758bdd8f63e
