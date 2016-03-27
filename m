From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] network-manager: use ping/ping6 from the nix store
Date: Sun, 27 Mar 2016 04:03:40 +0000
Message-ID: <14242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14242
X-GitHub-Login: peterhoeg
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
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #14103 and #14155 

NM upstream has a hardcoded path to /usr/bin/ping. One alternative is to replace that with a link to the suid wrapper for ping/ping6, but that breaks !NixOS. @abbradar excellent suggestion was to use the unwrapped version from the nix store as networkmanager runs as root anyway.

This patch changes:
- ping/ping6 are now used from the nix store
- we no longer try to make substitutions on a missing file
- we use file from the nix store instead of /usr/bin/file in the configure script

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14242
base-commit: 32b7b0009f168cb7e020d297c2f336ef352e9ec1
