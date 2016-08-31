From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plan9port: 2015-06-29 -> 2015-11-10
Date: Wed, 31 Aug 2016 05:09:03 +0000
Message-ID: <18141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18141
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Changes: https://github.com/NixOS/nixpkgs/pull/18141/files?w=1
Updated to latest upstream.
Fixed build warning about deprecated flags.
Ported chording patches from 9front.
Fixed up fontsrv for system fonts access (DejaVu in acme \ sam \ 9term should be possible now).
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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested normal acme operations and sam's patched chroding.

Tested `9 fontsrv & 9 9p ls font` to see fontstv lists system fonts correctly (See `9 man fontsrv` for fontsrv instructions).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18141
base-commit: 0d03a154aa05d7c8ed2837b5753bf48da8570233
