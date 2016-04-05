From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rxvt: 2.6.4 -> 2.7.10
Date: Tue, 05 Apr 2016 04:41:39 +0000
Message-ID: <14464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14464
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

_Please note, that points are not mandatory, but rather desired._

A strange bug appears here: the local libtool barfs with the message:
`libtool: not configured to build any kind of library`
and fails to compile rxvt - but builds and installs rclock.

In fact it is even reported on monitor build log:

http://monitor.nixos.org/buildlog?outpath=%2Fnix%2Fstore%2Fv62bp6fdvfny4np2irwm70szc4kxasqk-rxvt-2.7.10

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14464
base-commit: 9fc2dfabfd489d5cbe521bafc9485ba44cfb8a01
