From: "lostdj" <lostdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Grub Update
Date: Sat, 30 Aug 2014 10:46:55 +0000
Message-ID: <2449.c53955043@nixpkgs.nixlore.dev>
In-Reply-To: <2449@nixpkgs.nixlore.dev>
References: <2449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2449#issuecomment-53955043
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm nixnoob, but how to build this?

```
# nix-build /opt/nixpkgs/ -A linuxPackages.spl
/nix/store/r5s924wsrq8sb4sgq3g0cdmn1lys4n40-spl-0.6.3-3.12.27

# nix-build /opt/nixpkgs/ -A linuxPackages.zfs
/nix/store/hhmnqymahrjar3q33jn4i3ngz1g998yj-zfs-0.6.3-3.12.27

# nix-build -A grub2_zfs
libgrubkern.a(libgrubkern_a-getroot.o): In function `fini_libzfs':
getroot.c:(.text+0x7dc): undefined reference to `libzfs_fini'
libgrubkern.a(libgrubkern_a-getroot.o): In function `grub_get_libzfs_handle':
getroot.c:(.text+0x7f3): undefined reference to `libzfs_init'
libgrubkern.a(libgrubkern_a-getroot.o): In function `grub_util_find_root_devices_from_poolname':
getroot.c:(.text+0x14d): undefined reference to `zpool_open'
getroot.c:(.text+0x162): undefined reference to `zpool_get_config'
getroot.c:(.text+0x17b): undefined reference to `nvlist_lookup_nvlist'
getroot.c:(.text+0x1b5): undefined reference to `nvlist_lookup_nvlist_array'
getroot.c:(.text+0x234): undefined reference to `nvlist_lookup_nvlist_array'
getroot.c:(.text+0x266): undefined reference to `nvlist_lookup_string'
getroot.c:(.text+0x32f): undefined reference to `zpool_close'
collect2: error: ld returned 1 exit status
make[2]: *** [grub-ofpathname] Error 1
make[2]: Leaving directory `/tmp/nix-build-grub-2.02-beta2.drv-0/grub-2.02~beta2'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-grub-2.02-beta2.drv-0/grub-2.02~beta2'
make: *** [all] Error 2
builder for `/nix/store/hg7mgy2xmvf5x28j28hhfsjm0lg87rkq-grub-2.02-beta2.drv' failed with exit code 2
error: build of `/nix/store/hg7mgy2xmvf5x28j28hhfsjm0lg87rkq-grub-2.02-beta2.drv' failed
```

`/opt/nixpkgs/` is just a local upstream/master clone, nothing fancy.
