From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.containers: 0.15 -> 0.16
Date: Thu, 17 Mar 2016 12:35:50 +0000
Message-ID: <13990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13990
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This update was trickier than usual because the build system changed.
It tries to load `findlib` in the ocaml top-level via `#use "topfind"`, which was failing because the ocaml top-level doesn't know where the `topfind` file is.

Furthermore, apparently there is no environment variable that you can set to add a directory to the include/search paths of the ocaml top-level. This was worked-around by creating an ad-hoc `~/.ocamlinit` file.

cc @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13990
base-commit: aa6ab92d93827391a6e30e03fafcb504a0ad94fa
