From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: cc-wrapper: Fix a typo in param parsing
Date: Sat, 02 Apr 2016 17:38:45 +0000
Message-ID: <14401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14401
X-GitHub-Login: ktosiek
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes adding the 32bit linker when gcc is run with -m32. So far I've only tested building VirtualBox with this wrapper used only for the virtualbox's stdenv, I'll try building the whole thing properly overnight.

I did it while trying to fix VirtualBox, but I'm now getting `./result/bin/VirtualBox: relocation error: /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libpthread.so.0: symbol h_errno, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference` (which I assume is an unrelated error).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14401
base-commit: d681d580aecacd592dd1f1b0822c6d5887aebcf4
