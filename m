From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem when rebuilding sqlite from `release-19.09`
Date: Thu, 07 Nov 2019 19:08:41 +0000
Message-ID: <72992.c551220271@nixpkgs.nixlore.dev>
In-Reply-To: <72992@nixpkgs.nixlore.dev>
References: <72992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72992#issuecomment-551220271
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to admint that I don't understand such behavior:
```
[root@pioneer:~]# nix-env -i sqlite
installing 'sqlite-3.27.2+replication3'
these paths will be fetched (4.64 MiB download, 6.06 MiB unpacked):
  /nix/store/61h9hvbbjjdn2vakk191dnbgj5gw2haw-sqlite-3.27.2+replication3-dev
  /nix/store/bcw8azqnpj0jqi41s18mqv87cp85dr7d-sqlite-3.27.2+replication3-bin
  /nix/store/shazrwx3fmk2h5fv93a2dmbwzlvwq7zr-sqlite-3.27.2+replication3-debug
copying path '/nix/store/bcw8azqnpj0jqi41s18mqv87cp85dr7d-sqlite-3.27.2+replication3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/shazrwx3fmk2h5fv93a2dmbwzlvwq7zr-sqlite-3.27.2+replication3-debug' from 'https://cache.nixos.org'...
copying path '/nix/store/61h9hvbbjjdn2vakk191dnbgj5gw2haw-sqlite-3.27.2+replication3-dev' from 'https://cache.nixos.org'...
building '/nix/store/qqavs7kx5dqyb31kma7jm5fy2xa3w42v-user-environment.drv'...
created 4469 symlinks in user environment

[root@pioneer:~]# nixos-rebuild build
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/lqrx7rrg1yznj106hyabbzzlr1bwnswx-sqlite-3.27.2+replication3.drv
  /nix/store/9jwcgkl0c4a74sa6l4w3gksklig8kxjw-dqlite-0.2.6.drv
  /nix/store/xnfd6c3kc6mk0dc0c9bfkcrw9yx479wl-lxd-3.13.drv
  /nix/store/26gcxhz2fakayq1c10vjlm7s3lkhqgl2-unit-lxd.service.drv
  /nix/store/mzrvk8zwd0mixn6j9yimdb7bzvv152gz-system-path.drv
  /nix/store/r8jkrqhl2nz77vaa97vm105vnyccyqq3-dbus-1.drv
  /nix/store/jnnpl4vbyr9kfa2s1dhmv8c4ldz0vgbr-unit-dbus.service.drv
  /nix/store/spnxgkh3q72g7k1q4dhq5d2lj5rwvkq8-user-units.drv
  /nix/store/b5vq3dxx5bylimfwv01bf032bwnxkq4x-unit-dbus.service.drv
  /nix/store/mvi0crsn7b99dz0hxj8vlqxr6rp6nall-unit-polkit.service.drv
  /nix/store/mzja6kdizx0d2acspg42mhfmbl1qp9wz-unit-systemd-fsck-.service.drv
  /nix/store/zv90z1qj2ysq5w5vg3zfj11m7zhsv9ay-system-units.drv
  /nix/store/9mvhiy8ldl9xryiipwy4x54rdd9flapq-etc.drv
  /nix/store/7rprrfipf72zdkllayx1smics4nnvhda-nixos-system-pioneer-19.09.git.a1e77c6.drv
building '/nix/store/lqrx7rrg1yznj106hyabbzzlr1bwnswx-sqlite-3.27.2+replication3.drv'...
unpacking sources
unpacking source archive /nix/store/dicc11q3cwl8y7rn059f1rp6jp2bc7dx-source
source root is source
patching sources
applying patch /nix/store/rbw9gj3dhjyfbiimrcjnbqz0z61haqc5-cve_2019_16168.patch
can't find file to patch at input line 8
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|This fix is based on https://www.sqlite.org/src/vpatch?from=4f5b2d938194fab7&to=98357d8c1263920b
|and is adapted to the "amalgamated" source release.
|
|It addresses https://nvd.nist.gov/vuln/detail/CVE-2019-16168
|
|--- a/sqlite3.c        2019-07-10 20:07:04.000000000 +0200
|+++ b/sqlite3.c        2019-10-17 13:51:00.899376230 +0200
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
builder for '/nix/store/lqrx7rrg1yznj106hyabbzzlr1bwnswx-sqlite-3.27.2+replication3.drv' failed with exit code 1
cannot build derivation '/nix/store/9jwcgkl0c4a74sa6l4w3gksklig8kxjw-dqlite-0.2.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xnfd6c3kc6mk0dc0c9bfkcrw9yx479wl-lxd-3.13.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mzrvk8zwd0mixn6j9yimdb7bzvv152gz-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/26gcxhz2fakayq1c10vjlm7s3lkhqgl2-unit-lxd.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r8jkrqhl2nz77vaa97vm105vnyccyqq3-dbus-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mvi0crsn7b99dz0hxj8vlqxr6rp6nall-unit-polkit.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mzja6kdizx0d2acspg42mhfmbl1qp9wz-unit-systemd-fsck-.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b5vq3dxx5bylimfwv01bf032bwnxkq4x-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jnnpl4vbyr9kfa2s1dhmv8c4ldz0vgbr-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zv90z1qj2ysq5w5vg3zfj11m7zhsv9ay-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/spnxgkh3q72g7k1q4dhq5d2lj5rwvkq8-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9mvhiy8ldl9xryiipwy4x54rdd9flapq-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7rprrfipf72zdkllayx1smics4nnvhda-nixos-system-pioneer-19.09.git.a1e77c6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/7rprrfipf72zdkllayx1smics4nnvhda-nixos-system-pioneer-19.09.git.a1e77c6.drv' failed
```
