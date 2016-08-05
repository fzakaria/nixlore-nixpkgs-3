From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wavpack: 4.75.0 -> 4.80.0
Date: Fri, 05 Aug 2016 09:03:33 +0000
Message-ID: <17526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17526
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The _wavpack.pc.in_ fix introduced in the 4.70 package broke 4.75 pkg-config when things were fixed in upstream.

Additionally, the _clang_ stuff were fixed in 4.75.2.

As such, I reverted the out-of-date fixes for _wavpack.pc.in_ and _clang_  and updated to the latest 4.80.
Note I haven't tested _clang_. I just made sure upstream renamed the incompatible assembly instruction in _pack_x64.asm_ (previously _pack_x64.s_) and added the externs in _wavpack_local.h_.

p.s. ~~When this PR gets merged I'll push an update for audacioius that depends on the wavpack fix.~~ The PR is up and waits for this to get merged: https://github.com/NixOS/nixpkgs/pull/17543
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17526
base-commit: 1664279f0e710fcc331b9d0b5102d4561e8ef22c
