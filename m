From: "tavyc" <tavyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] raspberrypifw: Don't strip ELF files
Date: Tue, 30 Aug 2016 14:42:51 +0000
Message-ID: <18128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18128
X-GitHub-Login: tavyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Stripping ELF files breaks some executables:
`.../bin/raspivid: relocation error: .../bin/raspivid: symbol , version GLIBC_2.4 not defined in file libc.so.6 with link time reference`

After setting dontStrip:
`raspivid Camera App v1.3.12`

Tested on a Raspberry Pi 3 on release-16.09
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18128
base-commit: 29b5c72cbc0de993a3bc402b14cb5a00695b0a06
