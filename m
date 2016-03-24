From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Systemd: Allow specifying external generators
Date: Thu, 24 Mar 2016 14:49:05 +0000
Message-ID: <14178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14178
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a replacement for #14074. Please take a look at it for my motivation.

My goal was to enable `cryptsetup`-support in our systemd. This wasn't as easy as hoped because of a circular dependency between `systemd`, `lvm2`, and `cryptsetup`.

This PR implements a new approach: It adds support for external generator packages, allowing users to enable support for `cryptsetup` (and therefore `/etc/crypttab`) via:
```
systemd.generator-packages = [ 
  pkgs.systemd-cryptsetup-generator
];
```
This has the benefit over #14074 that we don't have to rebuild `systemd` anymore. Nor pulls it two instances of systemd into the system closure.

One thing to note is that it's possible to replicate the same behavior via:
```
systemd.generators = { 
  "systemd-cryptsetup-generator" = "${pkgs.systemd-cryptsetup-generator}/lib/systemd/system-generators/systemd-cryptsetup-generator";
};
```
Which I dislike quite a bit because you have to know about the internal directory structure of the generator package in order to use this. My implementation of `systemd.generator-packages` generates the paths automatically.
###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @<maintainer>

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14178
base-commit: f1f79505fc854a4eda421ab4d97d713bc6a2329b
