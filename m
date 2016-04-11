From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openmw: 0.36.1 -> 0.38.0
Date: Mon, 11 Apr 2016 01:36:11 +0000
Message-ID: <14587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14587
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
  - [x] openmw
  - [x] openmw-launcher
  - [x] openmw-wizard
  - [x] openmw-cs
  - [ ] openmw-essimporter (only help message tested)
  - [ ] openmw-iniimporter (only help message tested)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- I don't know why the package had a overrideDerivation for MyGUI.
- Upstream suggests using their fork of OpenSceneGraph https://github.com/OpenMW/osg. This wasn't done (yet?).
- The overrideDerivation for MyGUI is now used to remove MyGUI's dependency on Ogre, as suggested by upstream. This so the game can depend on only OSG instead of both Ogre and OSG, as there was a move from Ogre to OSG in the previous versions.
- The game requires hardware.opengl.s3tcSupport to be true. I don't know how to do that.

Upstream source for the above: https://wiki.openmw.org/index.php?title=Development_Environment_Setup#General_notes_on_dependencies

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14587
base-commit: 36a8c35461f3ff71d094e8d1185be9eb859f637d
