From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs-user unstable build error
Date: Tue, 10 Apr 2018 22:50:17 +0000
Message-ID: <38706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38706
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/mkdir -p '/nix/store/xp6v62m9zxq9dssravfx069v4axsx90v-zfs-user-2018-04-10/etc/systemd/system'
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 zfs-zed.service zfs-import-cache.service zfs-import-scan.service zfs-mount.service zfs-share.service zfs-import.target zfs.target '/nix/store/xp6v62m9zxq9dssravfx069v4axsx90v-zfs-user-2018-04-10/etc/systemd/system'
make[4]: Leaving directory '/tmp/nix-build-zfs-user-2018-04-10.drv-0/source/etc/systemd/system'
make[3]: Leaving directory '/tmp/nix-build-zfs-user-2018-04-10.drv-0/source/etc/systemd/system'
Making install in system-generators
make[3]: Entering directory '/tmp/nix-build-zfs-user-2018-04-10.drv-0/source/etc/systemd/system-generators'
make[4]: Entering directory '/tmp/nix-build-zfs-user-2018-04-10.drv-0/source/etc/systemd/system-generators'
make[4]: Nothing to be done for 'install-exec-am'.
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/mkdir -p '/usr/lib/systemd/system-generators'
/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/mkdir: cannot create directory '/usr/lib': Permission denied
make[4]: *** [Makefile:530: install-systemdgeneratorSCRIPTS] Error 1
make[4]: Leaving directory '/tmp/nix-build-zfs-user-2018-04-10.drv-0/source/etc/systemd/system-generators'
make[3]: *** [Makefile:622: install-am] Error 2
make[3]: Leaving directory '/tmp/nix-build-zfs-user-2018-04-10.drv-0/source/etc/systemd/system-generators'
make[2]: *** [Makefile:567: install-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-zfs-user-2018-04-10.drv-0/source/etc/systemd'
make[1]: *** [Makefile:567: install-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-zfs-user-2018-04-10.drv-0/source/etc'
make: *** [Makefile:742: install-recursive] Error 1
builder for '/nix/store/4gcngg089rzh6g0pdfb41b1f8wpfzv04-zfs-user-2018-04-10.drv' failed with exit code 2
cannot build derivation '/nix/store/79h15xbnfngy8a1nz1ljdxfx5p5l0sn3-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k79m2vfmdqv0g5kxsyw99rgnl0fyf4cf-extra-utils.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k2qkvm0wp7mhfp67svv3976pd3ixk47d-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2cc9fhqnylkijhscfwzdsmalnngq001s-nixos-system-nixnas-18.09pre135219.f28bf68bc4f.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2cc9fhqnylkijhscfwzdsmalnngq001s-nixos-system-nixnas-18.09pre135219.f28bf68bc4f.drv' failed
```

### Steps to reproduce

Install ZFS unstable.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.15, NixOS, 18.09pre134828.62dc989963c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.09pre135219.f28bf68bc4f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38706
