From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kernel 5.1: enable crashDump
Date: Sun, 12 May 2019 08:25:19 +0000
Message-ID: <61351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61351
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Not build kernel with crashDump
Error:
```
  LD [M]  drivers/hwtracing/stm/stm_p_sys-t.ko
  LD [M]  drivers/i2c/algos/i2c-algo-bit.ko
  LD [M]  drivers/i2c/algos/i2c-algo-pca.ko
  LD [M]  drivers/i2c/busses/i2c-ali1535.ko
  LD [M]  drivers/i2c/busses/i2c-ali1563.ko
  LD [M]  drivers/i2c/busses/i2c-ali15x3.ko
  LD [M]  drivers/i2c/busses/i2c-amd756-s4882.ko
  LD [M]  drivers/i2c/busses/i2c-amd756.ko
  LD [M]  drivers/i2c/busses/i2c-amd8111.ko
  LD [M]  drivers/i2c/busses/i2c-cbus-gpio.ko
  LD [M]  drivers/i2c/busses/i2c-cros-ec-tunnel.ko
  LD [M]  drivers/i2c/busses/i2c-designware-core.ko
  LD [M]  drivers/i2c/busses/i2c-designware-pci.ko
  LD [M]  drivers/i2c/busses/i2c-designware-platform.ko
  LD [M]  drivers/i2c/busses/i2c-diolan-u2c.ko
/nix/store/5p8qcz6i13ymgf80kimhx2g9pb5r5nia-bash-4.4-p23/bin/bash: line 0: printf: write error: No space left on device
  LD [M]  drivers/i2c/busses/i2c-dln2.ko
make[3]: *** [../scripts/Makefile.modpost:128: drivers/hwtracing/stm/stm_console.ko] Error 1
make[3]: *** Deleting file 'drivers/hwtracing/stm/stm_console.ko'
make[3]: *** Waiting for unfinished jobs....
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modpost:128: drivers/hwtracing/stm/stm_core.ko] Error 1
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: drivers/hwtracing/stm/stm_heartbeat.ko: final close failed: No space left on device
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: final link failed: No space left on device
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modpost:128: drivers/hwtracing/stm/stm_heartbeat.ko] Error 1
make[3]: *** [../scripts/Makefile.modpost:128: drivers/hwtracing/stm/stm_ftrace.ko] Error 1
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: drivers/hwtracing/stm/stm_p_sys-t.ko: final close failed: No space left on device
make[3]: *** [../scripts/Makefile.modpost:128: drivers/hwtracing/stm/stm_p_sys-t.ko] Error 1
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: : final link failed: drivers/hwtracing/stm/stm_p_basic.koNo space left on device: final close failed:
No space left on device
make[3]: *** [../scripts/Makefile.modpost:128: drivers/i2c/algos/i2c-algo-bit.ko] Error 1
make[3]: *** [../scripts/Makefile.modpost:128: drivers/hwtracing/stm/stm_p_basic.ko] Error 1
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: final link failed: : final link failed: No space left on device
No space left on device
make[3]: *** [../scripts/Makefile.modpost:128: drivers/i2c/busses/i2c-ali15x3.ko] Error 1
make[3]: *** [../scripts/Makefile.modpost:128: drivers/i2c/algos/i2c-algo-pca.ko] Error 1
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modpost:128: drivers/i2c/busses/i2c-ali1535.ko] Error 1
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: drivers/i2c/busses/i2c-ali1563.ko: final close failed: No space left on device
make[3]: *** [../scripts/Makefile.modpost:128: drivers/i2c/busses/i2c-ali1563.ko] Error 1
make[3]: *** [../scripts/Makefile.modpost:128: drivers/gpu/drm/nouveau/nouveau.ko] Error 1
make[2]: *** [/build/linux-5.1/Makefile:1268: modules] Error 2
make[1]: *** [Makefile:169: sub-make] Error 2
make: *** [Makefile:15: __sub-make] Error 2
builder for '/nix/store/vnla90ffpdmhallgc1l93dx98dslfdam-linux-5.1.drv' failed with exit code 2
cannot build derivation '/nix/store/412dqjky38gpjia92868nq7y1962i7wx-nixos-system-elven.pw-19.09.git.6ea76cb.drv': 1 dependencies couldn't be built
error: build of '/nix/store/412dqjky38gpjia92868nq7y1962i7wx-nixos-system-elven.pw-19.09.git.6ea76cb.drv' failed

```
### Steps to reproduce
Added to config - boot.crashDump.enable = true;
Run nixos-rebuild

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.0-hardened, NixOS, 19.09.git.6ea76cb (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre179305.926a525876f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

df -h
```
Файловая система               Размер Использовано  Дост Использовано% Cмонтировано в
devtmpfs                         1,2G         4,0K  1,2G            1% /dev
tmpfs                             12G            0   12G            0% /dev/shm
tmpfs                            5,8G          14M  5,8G            1% /run
tmpfs                             12G         360K   12G            1% /run/wrappers
tmpfs                             12G            0   12G            0% /sys/fs/cgroup
tmpfs                             12G         4,0K   12G            1% /tmp
tmpfs                            2,4G         4,0K  2,4G            1% /run/user/1737
/dev/md127                       2,0G         788M  1,1G           42% /boot
ztank/nixos/root1                136G         128K  136G            1% /
ztank/nixos/nix                  139G         3,9G  136G            3% /nix
ztank/nixos/var                  136G         262M  136G            1% /var
ztank/home/user                    136G         727M  136G            1% /home/user
ztank/data/db/mysql/db           136G        1008K  136G            1% /var/data/db/mysql/db
ztank/data/libvirt               143G         7,2G  136G            6% /var/lib/libvirt
ztank/data/docker                136G         6,8M  136G            1% /var/lib/docker
ztank/data/tftp                  136G         384K  136G            1% /var/data/tftp
ztank/home/root                  136G         7,0M  136G            1% /root
ztank/nixos/cfg                  136G         384K  136G            1% /etc/nixos
ztank/nixos/tmp_var              136G         128K  136G            1% /var/tmp
ztank/data/db/mysql/dblogs       136G          51M  136G            1% /var/data/db/mysql/dblogs
ztank/data/db/logs               136G         384K  136G            1% /var/data/db/logs
ztank/data/db/mysql/db_tokudb    136G          32K  136G            1% /var/data/db/mysql/db_tokudb
ztank/data/db/mysql/db_rocksdb   136G         768K  136G            1% /var/data/db/mysql/db_rocksdb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61351
