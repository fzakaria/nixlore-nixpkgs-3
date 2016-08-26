From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Fri, 26 Aug 2016 13:48:19 +0000
Message-ID: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Glibc fails to build during a rebuild-switch due to:

```
/nix/store/0p18wvjfcxq3n9s4bawvglj53iwhmpr9-stdenv-linux-boot/setup: /tmp/nix-build-glibc-2.24.drv-0/build/../glibc-2.24/configure: /bin/sh: bad interpreter: No such file or directory
```

Full log attached below.
### Steps to reproduce

sudo _NIXOS_REBUILD_REEXEC=1 nixos-rebuild switch -I nixpkgs=${NIXPKGS} --max-jobs 8 --cores 8
## Technical details
- System: NixOS unstable
- Nix version: 1.11.2
- Nixpkgs version: "16.09.git.3de68a3"

```
[deepfire@andromedae:~]$ nix-store --realise /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv
these derivations will be built:
  /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv
building path(s) ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’, ‘/nix/store/v
h1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’
unpacking sources
unpacking source archive /nix/store/qqsrh7jkwdywp4hj0wicf2541g9kdy0v-glibc-2.24.tar.gz
source root is glibc-2.24
setting SOURCE_DATE_EPOCH to timestamp 1470103296 of file glibc-2.24/wctype/wctype_l.c
patching sources
applying patch /nix/store/r0rc2prwi70hgw4jray5a8sd41fhvjm7-rpcgen-path.patch
patching file sunrpc/rpc_main.c
applying patch /nix/store/svkayyzppy2ncmax2m4klgqkya61ln83-nix-locale-archive.patch
patching file locale/loadarchive.c
Hunk #1 succeeded at 124 (offset 1 line).
Hunk #2 succeeded at 222 (offset 1 line).
Hunk #3 succeeded at 417 (offset 5 lines).
patching file locale/programs/locale.c
Hunk #1 succeeded at 635 (offset 7 lines).
Hunk #2 succeeded at 662 (offset 7 lines).
patching file locale/programs/locarchive.c
Hunk #1 succeeded at 553 (offset 44 lines).
Hunk #2 succeeded at 592 with fuzz 1 (offset 50 lines).
applying patch /nix/store/5vbd382jzryfwsa30fmaci5z1x6g4sgj-dont-use-system-ld-so-cache.patch
patching file elf/ldconfig.c
Hunk #1 succeeded at 51 (offset 1 line).
patching file elf/Makefile
Hunk #1 succeeded at 470 with fuzz 1 (offset 55 lines).
patching file sysdeps/generic/dl-cache.h
applying patch /nix/store/mnglr8rr7nl444h7p50ysyq8qd0fm1lm-dont-use-system-ld-so-preload.patch
patching file elf/rtld.c
Hunk #1 succeeded at 1509 (offset -4 lines).
applying patch /nix/store/29g1iy1lyc1qgg5mjjjlbjz5z2gzv384-glibc-crypt-blowfish.patch
patching file crypt/crypt_blowfish.c
patching file crypt/crypt-entry.c
Hunk #1 succeeded at 51 (offset -10 lines).
Hunk #2 succeeded at 65 (offset -10 lines).
Hunk #3 succeeded at 106 (offset -12 lines).
patching file crypt/Makefile
Hunk #1 succeeded at 28 (offset 2 lines).
applying patch /nix/store/za0pg7fmysrcwrqcal26fnmzw6vycgdn-fix_path_attribute_in_getconf.patch
patching file sysdeps/unix/confstr.h
patching file nscd/nscd_stat.c
configuring
configure flags: --disable-static --prefix=/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24         --bindir=/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin/bin --sbindir=/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin/sbin         --includedir=/nix/store/8ic0jwg3p5vcwx52k4781n987hmv0bks-glibc-2.24-dev/include --oldincludedir=/nix/store/8ic0jwg3p5vcwx52k4781n987hmv0bks-glibc-2.24-dev/include         --mandir=/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin/share/man --infodir=/nix/store/lras6zr1hs72yvv1ny04wpj022bxzfvg-glibc-2.24-bin/share/info         --docdir=/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/share/doc/glibc         --libdir=/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/lib --libexecdir=/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/libexec         --localedir=/nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/share/locale         -C --enable-add-ons --enable-obsolete-rpc --sysconfdir=/etc libc_cv_ssp=no --with-headers=/nix/store/4a2p416gjhwriy94wkvwmgsbsdg1ywdz-linux-headers-4.4.10/include --disable-profile --enable-kernel=2.6.32
/nix/store/0p18wvjfcxq3n9s4bawvglj53iwhmpr9-stdenv-linux-boot/setup: /tmp/nix-build-glibc-2.24.drv-0/build/../glibc-2.24/configure: /bin/sh: bad interpreter: No such file or directory
note: keeping build directory ‘/tmp/nix-build-glibc-2.24.drv-0’
builder for ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’ failed with exit code 126
error: build of ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18015
