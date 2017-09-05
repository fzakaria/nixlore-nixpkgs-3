From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-unstable is broken on Debian 9
Date: Tue, 05 Sep 2017 10:54:30 +0000
Message-ID: <29014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29014
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Perhaps on other distros too.

### Steps to reproduce

Some packages doing patchelf, e.g. Atom. Try to use ldd on patched binary.
```
./result/share/atom/atom: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/5323vmjkq57551lrwsb8ipdx9b2c3h62-expat-2.2.4/lib/libexpat.so.1)
./result/share/atom/atom: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/m4840if5vnjmx4vc07wfwzbw2chh5b6b-util-linux-2.30/lib/libmount.so.1)
./result/share/atom/atom: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/m4840if5vnjmx4vc07wfwzbw2chh5b6b-util-linux-2.30/lib/libblkid.so.1)
./result/share/atom/atom: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/m4840if5vnjmx4vc07wfwzbw2chh5b6b-util-linux-2.30/lib/libuuid.so.1)
./result/share/atom/atom: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/v6j300hb2ib9lxi88k81h8xi2w49p53y-gnutls-3.5.14/lib/libgnutls.so.30)
./result/share/atom/atom: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/sgjc1147vi5hd57ck9xgck5xjkydg5lz-glibc-2.25/lib/libcrypt.so.1)
```
Some libraries are not looked in /nix/store
```
$ ldd ./result/share/atom/atom | grep -v "/nix"
	linux-vdso.so.1 (0x00007ffcd8121000)
	libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007ff468d4c000)
	librt.so.1 => /lib/x86_64-linux-gnu/librt.so.1 (0x00007ff464938000)
	libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x00007ff462e27000)
	libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007ff462578000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007ff461fc2000)
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29014
