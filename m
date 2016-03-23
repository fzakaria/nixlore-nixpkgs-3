From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services: Add Tahoe-LAFS service.
Date: Wed, 23 Mar 2016 06:47:28 +0000
Message-ID: <14145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14145
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! This PR adds tentative (but more or less functional) Tahoe-LAFS service functionality to NixOS.

I have tested this PR by using `nixos-rebuild build-vm` and confirming that the resulting VM has a systemd service which runs Tahoe when started.

I have also tested that a personal machine with NixOS deploys this service as expected using standard `nixos-rebuild switch` incantations.

Not all Tahoe configuration is exposed, but all of the stuff that I cared about is exposed. This should be more or less enough to get a small grid online.
###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #<insert id>

cc @<maintainer>

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14145
base-commit: 0660ff562581a813cbc8fb108e9908b1203029b2
