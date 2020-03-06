From: "DanielFabian" <DanielFabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaLegacy390 causes a collision
Date: Fri, 06 Mar 2020 22:56:16 +0000
Message-ID: <81933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81933
X-GitHub-Login: DanielFabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have an old-ish laptop that needs `nvidiaLegacy390` drivers. And even though I added
`services.xserver.videoDrivers = [ "intel" "nvidiaLegacy390" ]`, somehow the non-legacy ones get pulled in too and cause the compile to fail. They lead to a collision. See below.

**To Reproduce**
Steps to reproduce the behavior:
1. Using nixos channel 20.03 as of roughly yesterday night.
2. This error only happens if I add `nvidiaLegacy390`. Just the `intel` ones work fine.

**Expected behavior**
The compilation should work.

**Screenshots**
```
/etc/profiles/per-user/dany/bin/pastebinit:42: DeprecationWarning: dist() and linux_distribution() functions are deprecated in Python 3.5
  release = platform.linux_distribution()[0].lower()
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/v2cdwcnfnda59q0mvcx7kns9phv77xiy-nvidia-persistenced-390.132.drv
  /nix/store/24i9kv1s0x1byfijk70g5n3mr72521bd-nvidia-persistenced-390.132_fish-completions.drv
  /nix/store/6wz42zvk5ccgxzc9zw2kppa1d9qqr78a-nvidia-settings-390.132.drv
  /nix/store/pvnmsnwxl9793n991ksfzg4paa1lksli-system-path.drv
  /nix/store/k2c3qj6cmwmd7py2lwd6bc9n00sxy14r-dbus-1.drv
  /nix/store/644lzqya5lfxbx1hzm75i9lib1dyzz6k-unit-dbus.service.drv
  /nix/store/3657wpig81d6ivbfq130pkqrl54hn60p-user-units.drv
  /nix/store/3v24ayarva0rj53ndzgafqc686ja1ybr-xserver.conf.drv
  /nix/store/58nd7v864gaxrmbrk71rydym5h37kpr7-unit-polkit.service.drv
  /nix/store/mgk9q5mfjvmh9b6hpkx13lfzhs2jh75a-unit-dbus.service.drv
  /nix/store/qmkb8w5nj7ibkyrgy90xr61csn7jq0gd-unit-systemd-fsck-.service.drv
  /nix/store/f40w930c87z9d0xl1jww9i7bq9fkd1d7-system-units.drv
  /nix/store/dwnz2nfgggb9g5lgdafiydp5gcv6avcz-opengl-drivers.drv
  /nix/store/hzrxxfx808nm1j7vxp0aiywilry0m3id-etc-nixos.conf.drv
  /nix/store/fqfrg06vmink4p7bx2l1iav9vsw4kvv4-nvidia-x11-390.132-5.4.23_fish-completions.drv
  /nix/store/j0g3d9aa05b6q1wjwvanwrbzi523591y-nvidia-settings-390.132_fish-completions.drv
  /nix/store/mmc35pbwq7bsdsfsfv8vsvxl3pfs693p-system_fish-completions.drv
  /nix/store/5396wh1hc62v3sv97bzs85qqrki714p4-etc.drv
  /nix/store/pdia6cgw020wr33xskd8i3k48y3qfzs1-kernel-modules.drv
  /nix/store/m3sbx2m3glvbm2xnhpbxkssyf69p96i4-linux-5.4.23-modules.drv
  /nix/store/k98knbfj7m2nk4r5n5yfq7ib55r09cgl-linux-5.4.23-modules-shrunk.drv
  /nix/store/9njww0yfhv7qac771c6zsipr3abhazbv-stage-1-init.sh.drv
  /nix/store/y1gvs3d2zw6bqf66dnbbacvrx7f9p24k-initrd-linux-5.4.23.drv
  /nix/store/2y2mnylyaxz168ga1al6gx347j67p22y-nixos-system-dany-laptop-linux-20.03beta441.08bcfe14ae2.drv
building '/nix/store/pdia6cgw020wr33xskd8i3k48y3qfzs1-kernel-modules.drv'...
building '/nix/store/fqfrg06vmink4p7bx2l1iav9vsw4kvv4-nvidia-x11-390.132-5.4.23_fish-completions.drv'...
building '/nix/store/dwnz2nfgggb9g5lgdafiydp5gcv6avcz-opengl-drivers.drv'...
building '/nix/store/v2cdwcnfnda59q0mvcx7kns9phv77xiy-nvidia-persistenced-390.132.drv'...
collision between `/nix/store/b1w2nv306jimq369929vmmajlkqxp0kh-nvidia-x11-440.59-5.4.23-bin/origBin/nvidia-smi' and `/nix/store/s6ks1f8v73zkrrj59p0r9k3gl8yq5046-nvidia-x11-390.132-5.4.23-bin/origBin/nvidia-smi'
builder for '/nix/store/pdia6cgw020wr33xskd8i3k48y3qfzs1-kernel-modules.drv' failed with exit code 25
cannot build derivation '/nix/store/2y2mnylyaxz168ga1al6gx347j67p22y-nixos-system-dany-laptop-linux-20.03beta441.08bcfe14ae2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2y2mnylyaxz168ga1al6gx347j67p22y-nixos-system-dany-laptop-linux-20.03beta441.08bcfe14ae2.drv' failed
```

**Additional context**
The nvidia current drivers, i.e. 440 don't support my GPU anymore.

**Metadata**
```
these paths will be fetched (0.34 MiB download, 1.58 MiB unpacked):
  /nix/store/bpdpkkjpk2jmvjk6g08bjy1mvw14dyxd-gnumake-4.2.1
  /nix/store/ck9xy9qgpjhp3k80pwhlff9mq80w3ax5-patchelf-0.9
  /nix/store/ikywdrvfib46c2rwiphig16bppv8csv4-stdenv-linux
  /nix/store/y1zkc1ndh22ynwqbjnm6hp6rmcd89k4h-bash-interactive-4.4-p23-dev
copying path '/nix/store/y1zkc1ndh22ynwqbjnm6hp6rmcd89k4h-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bpdpkkjpk2jmvjk6g08bjy1mvw14dyxd-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ck9xy9qgpjhp3k80pwhlff9mq80w3ax5-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/ikywdrvfib46c2rwiphig16bppv8csv4-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.23, NixOS, 20.03beta441.08bcfe14ae2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta441.08bcfe14ae2, nixpkgs-20.03beta441.08bcfe14ae2, nixpkgs-unstable-20.09pre215871.c667aba79ce"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81933
