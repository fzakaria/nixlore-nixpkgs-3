From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Remove deleted or broken npm packages
Date: Tue, 05 Apr 2016 15:54:28 +0000
Message-ID: <14475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14475
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More
- Remove npm packages that are either deleted or broken upstream
- Add eslint npm package
- I used npm2nix with the patch in https://github.com/NixOS/npm2nix/pull/37 which fixes the build of `node-packages-generated.nix`.

cc @offlinehacker @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14475
base-commit: 822665f06697d6d73c5d1cce4788518453e99f17
