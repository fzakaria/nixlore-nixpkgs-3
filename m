From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dynamic-colors: 2013-12-28 -> 0.2.0
Date: Thu, 17 Mar 2016 10:35:23 +0000
Message-ID: <13988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13988
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

first contribution from here. I wanted to try things out with an easy packaging task, so here goes:
- new upstream for package
- changes to packaging:
  - no longer depend on tmux and vim
  - do not inject env variable (and thus we do not use wrapProgram) as upstream does not need it
- we do not have to patch the source
- added myself as maintainer (there was previously none)
###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13988
base-commit: 174d5eac357b4435afd7ff38b7e4158cc0d601ca
