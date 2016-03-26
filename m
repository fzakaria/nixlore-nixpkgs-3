From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] evince: add shared_mime_info dir to XDG_DATA_DIRS env variable
Date: Sat, 26 Mar 2016 14:10:21 +0000
Message-ID: <14217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14217
X-GitHub-Login: romildo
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue reported by @DamienCassou at PR #14121 

`wrapGAppsHook` does not automatically add `${shared_mime_info}/share` to `XDG_DATA_DIRS` environment variable. This PR does it explicitly.

cc @DamienCassou 
cc @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14217
base-commit: 1f3b838d51508cb7690542b152749f1def6dac61
