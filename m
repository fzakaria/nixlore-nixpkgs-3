From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] CD/DVD writing improvements
Date: Thu, 21 Apr 2016 14:55:21 +0000
Message-ID: <14871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14871
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Right now we have several packages depend on cdrtools and others depend on cdrkit. Both have their advantages and disadvantages: cdrtools are newer and maintained but have [possible licensing problems](https://en.wikipedia.org/wiki/Cdrtools#License_compatibility_controversy), so they and all packages using them are not built on Hydra. Meanwhile cdrkit is not maintained for 5 years but free fork of cdrtools -- it can be freely built but has bugs and problems that are not fixed.

Because all software using them have support for both packages and search for them in `PATH` I propose to defer choice to the user instead. This way Brasero and dvd-slideshow are built on Hydra and K3B doesn't force to use cdrkit. Notice that this is a breaking change: user is expected to add either cdrtools or cdrkit to his `environmentPackages`. I've noted that in the release notes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14871
base-commit: 23f3d86a3be8188a7623fe74727e8c842d01e633
