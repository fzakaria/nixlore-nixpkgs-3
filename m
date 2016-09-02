From: "tavyc" <tavyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quagga service: init
Date: Fri, 02 Sep 2016 09:32:05 +0000
Message-ID: <18207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18207
X-GitHub-Login: tavyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds a NixOS module to configure the Quagga IP routing software suite.

Included is a test case which sets up a network of 4 machines and verifies the correct operation of a minimal OSPF configuration; it takes about a minute to run.

Tested on master and in production on multiple machines running release-16.03.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18207
base-commit: 0bdec3194acbd3f42e467a45225ed0f15f9a13b1
