From: "swarren83" <swarren83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gocd-server: 16.5.0-3309 -> 16.6.0-3590
Date: Wed, 27 Jul 2016 15:39:19 +0000
Message-ID: <17304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17304
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
  - tested using `nix-build`
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  - https://gist.github.com/swarren83/3acfc0e8408a3658a185826b8b291896
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Update gocd-server package version to 16.6.0-3590 including new sha.  Modify heapSize
and maxMemory mkOption to accurately reflect their intended purpose of configuring
initial java heap sizes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17304
base-commit: 86393cfc205c4f8d474b928878b45b118f2c7b16
