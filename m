From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [18.03] zfs-user-2018-04-10 derivation can't be built (zfsUnstable)
Date: Thu, 12 Apr 2018 16:09:10 +0000
Message-ID: <38859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38859
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
# nixos-rebuild boot
```
results in an error that `builder for '/nix/store/x56h8yn2jjj0nppn9w6y7hzx8x2h57b0-zfs-user-2018-04-10.drv' failed with exit code 2`

Relevant log:
```
Making install in system-generators
make[3]: Entering directory '/build/source/etc/systemd/system-generators'
make[4]: Entering directory '/build/source/etc/systemd/system-generators'
make[4]: Nothing to be done for 'install-exec-am'.
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/mkdir -p '/usr/lib/systemd/system-generators'
/nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/mkdir: cannot create directory '/usr': Permission denied
make[4]: *** [Makefile:530: install-systemdgeneratorSCRIPTS] Error 1
make[4]: Leaving directory '/build/source/etc/systemd/system-generators'
make[3]: *** [Makefile:619: install-am] Error 2
make[3]: Leaving directory '/build/source/etc/systemd/system-generators'
make[2]: *** [Makefile:567: install-recursive] Error 1
make[2]: Leaving directory '/build/source/etc/systemd'
make[1]: *** [Makefile:567: install-recursive] Error 1
make[1]: Leaving directory '/build/source/etc'
make: *** [Makefile:742: install-recursive] Error 1

```

### Steps to reproduce
My ZFS confiugration is:
```
  boot.supportedFilesystems = [ "zfs" ];

  boot.zfs = {
    enableUnstable = true;
    forceImportRoot = false;
    forceImportAll = false;
  };
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(benny): `""`
 - channels(root): `"nixos-18.03.131953.cc95cbed4a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

cc: @Mic92 (due to being the person that commited the last change relevant to zfs)

Full log: 
[zfsUnstable_zfs-user.log](https://github.com/NixOS/nixpkgs/files/1904031/zfsUnstable_zfs-user.log)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38859
