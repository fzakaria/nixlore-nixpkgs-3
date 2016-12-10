From: "thearchitect" <thearchitect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error enabling libvirtd
Date: Sat, 10 Dec 2016 16:12:29 +0000
Message-ID: <21011.c266219002@nixpkgs.nixlore.dev>
In-Reply-To: <21011@nixpkgs.nixlore.dev>
References: <21011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21011#issuecomment-266219002
X-GitHub-Login: thearchitect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executing `nix-env -f '<nixpkgs>' -iA xen` is fine:
```
installing ‘xen-4.5.5’
these paths will be fetched (10.49 MiB download, 47.15 MiB unpacked):
  /nix/store/h901aghgs2apzg63bj1yzpff1y9dapc6-xen-4.5.5
fetching path ‘/nix/store/h901aghgs2apzg63bj1yzpff1y9dapc6-xen-4.5.5’...

*** Downloading ‘https://cache.nixos.org/nar/12mjqcvfg09rhyf2as35vf6ifm1r71lns3hajqfwkxfkpnhf4ndm.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/h901aghgs2apzg63bj1yzpff1y9dapc6-xen-4.5.5’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 10.4M  100 10.4M    0     0   151k      0  0:01:10  0:01:10 --:--:--  156k

building path(s) ‘/nix/store/6a38abygd2qz8d2hhcljmb2rfx33rk9c-user-environment’
created 7 symlinks in user environment
```
But adding `xen` to `environment.systemPackages` results in the following output:
```
nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/hh7d9bsp0a3fi5fy2rammfx0ah6vya4i-xen-4.5.5.drv
  /nix/store/69c0bwni808qgcsd38q75qc5p6r01in0-system-path.drv
  /nix/store/46lypd6mikn57fbhdhwy7pp1nikffjsk-dbus-conf.drv
  /nix/store/98v4vpadhk8h457id9vzcfcbdqgjxb34-unit-polkit.service.drv
  /nix/store/i5i2g3wxbs3vrzl1fspcdn4n2mn2dh53-unit-dbus.service.drv
  /nix/store/9804v8hby6h8bz7byb880i0xafzd39z6-system-units.drv
  /nix/store/z4h6zlgw801wx5dbpppnxk308nl6xjyc-unit-dbus.service.drv
  /nix/store/hlw1vl7yyyxfv18xhf5dfzxsn8hfycr6-user-units.drv
  /nix/store/isl7jn78wc58hhmkzicv9ghjdkz3grgb-etc.drv
  /nix/store/0qam9y0sirfxavfhp5s23xh2vmnv8qqd-nixos-system-zion-16.09.1229.f52eaf4.drv
building path(s) ‘/nix/store/ngdq26bh78hpv2mizby8bz20gd7rl4pc-xen-4.5.5’
unpacking sources
unpacking source archive /nix/store/kl47mr510mp2fdp1z0b19ym3q07bxv08-xen-4.5.5.tar.gz
source root is xen-4.5.5
setting SOURCE_DATE_EPOCH to timestamp 1474351164 of file xen-4.5.5/xen/xsm/xsm_policy.c
patching sources
applying patch /nix/store/frbl4590ah8g1lp1jlfl1c4q6y4v08hs-0001-libxl-Spice-image-compression-setting-support-for-up.patch
patching file docs/man/xl.cfg.pod.5
Hunk #1 succeeded at 1423 (offset -4 lines).
patching file tools/libxl/libxl.h
patching file tools/libxl/libxl_dm.c
Hunk #1 succeeded at 421 (offset 23 lines).
patching file tools/libxl/libxl_types.idl
Hunk #1 succeeded at 240 (offset -1 lines).
patching file tools/libxl/xl_cmdimpl.c
Hunk #1 succeeded at 1938 (offset -10 lines).
applying patch /nix/store/3wa5xlnhfbbq3fwqvs9c31fi7daq08hb-0002-libxl-Spice-streaming-video-setting-support-for-upst.patch
patching file docs/man/xl.cfg.pod.5
Hunk #1 succeeded at 1429 (offset -4 lines).
patching file tools/libxl/libxl.h
patching file tools/libxl/libxl_dm.c
Hunk #1 succeeded at 425 (offset 23 lines).
patching file tools/libxl/libxl_types.idl
Hunk #1 succeeded at 241 (offset -1 lines).
patching file tools/libxl/xl_cmdimpl.c
Hunk #1 succeeded at 1940 (offset -10 lines).
applying patch /nix/store/aqqzc5jfzkaw98630m3q9n97d1zd6j5r-0003-Add-qxl-vga-interface-support-for-upstream-qem.patch
patching file docs/man/xl.cfg.pod.5
Hunk #1 succeeded at 1294 (offset -66 lines).
Hunk #2 succeeded at 1308 (offset -66 lines).
patching file tools/libxl/libxl.h
Hunk #1 succeeded at 506 (offset -29 lines).
patching file tools/libxl/libxl_create.c
Hunk #1 succeeded at 240 (offset -8 lines).
Hunk #2 succeeded at 268 (offset -8 lines).
patching file tools/libxl/libxl_dm.c
Hunk #1 succeeded at 267 (offset 16 lines).
Hunk #2 succeeded at 633 (offset 6 lines).
patching file tools/libxl/libxl_types.idl
Hunk #1 succeeded at 181 (offset -2 lines).
patching file tools/libxl/xl_cmdimpl.c
Hunk #1 succeeded at 1910 (offset -205 lines).
patching file src/Kconfig
configuring
no configure script, doing nothing
substitute(): file 'tools/hotplug/Linux/xen-backend.rules' does not exist
builder for ‘/nix/store/hh7d9bsp0a3fi5fy2rammfx0ah6vya4i-xen-4.5.5.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/69c0bwni808qgcsd38q75qc5p6r01in0-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0qam9y0sirfxavfhp5s23xh2vmnv8qqd-nixos-system-zion-16.09.1229.f52eaf4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0qam9y0sirfxavfhp5s23xh2vmnv8qqd-nixos-system-zion-16.09.1229.f52eaf4.drv’ failed
```
I have only few months of NixOS experience, but I have 4 servers using NixOS and never seen error of such kind...
