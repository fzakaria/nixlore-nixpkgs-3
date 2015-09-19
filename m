From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sat, 19 Sep 2015 22:00:23 +0000
Message-ID: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have NixOS installed on a mid-2015 Macbook Pro. The WiFi is not working. More specifically, the wireless chip is not being detected. When enabling the broadcom drivers I get a compile error while running `nixos-rebuild switch`.

Some info:

```
$ sudo lshw -C network
  *-network
       description: Ethernet interface
       physical id: 0
       bus info: pci@0000:0b:00.0
       logical name: enp11s0
       version: 00
       serial: 98:5a:eb:c6:9d:c7
       size: 1Gbit/s
       capacity: 1Gbit/s
       width: 64 bits
       clock: 33MHz
       capabilities: pm vpd msi msix pciexpress bus_master cap_list rom ethernet physical tp 10bt 10bt-fd 100bt 100bt-fd 1000bt 1000bt-fd autonegotiation
       configuration: autonegotiation=on broadcast=yes driver=tg3 driverversion=3.137 duplex=full firmware=57762-a1.10 ip=192.168.178.95 latency=0 link=yes multicast=yes port=twisted pair speed=1Gbit/s
       resources: irq:16 memory:bcf00000-bcf0ffff memory:bcf10000-bcf1ffff memory:b0f00000-b0f0ffff
  *-network UNCLAIMED
       physical id: 0
       bus info: pci@0000:04:00.0
       version: 01
       width: 64 bits
       clock: 33MHz
       capabilities: pm msi pciexpress bus_master cap_list
       configuration: latency=0
       resources: memory:b0800000-b0807fff memory:b0400000-b07fffff
```

In my `hardware-configuration.nix` I have: 

```
boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
```

and in my `configuration.nix` I have:

```
boot.kernelPackages = pkgs.linuxPackages_4_2;
networking.enableB43Firmware = true;
```

When I run `sudo nixos-rebuild switch` I get the following error:

```
building Nix...
building the system configuration...
download-from-binary-cache.pl: NAR info file ‘http://hydra.nixos.org/aavdh644qh7f0ca8x26is5wqark11635.narinfo’ is signed by unknown key ‘hydra.nixos.org-1’; ignoring
download-from-binary-cache.pl: NAR info file ‘http://hydra.nixos.org/7nc7c92vb7in9bn37rwkyrzk8qgw06rx.narinfo’ is signed by unknown key ‘hydra.nixos.org-1’; ignoring
these derivations will be built:
  /nix/store/32n3c0lwc7lfi57kqzakvjpn3rw8ginn-user-units.drv
  /nix/store/hrswk4cpgffwbvy43igw438l2h3xn9kx-google-talkplugin_5.4.2.0-1_amd64.deb.drv
  /nix/store/k5ddwa2hv1gk5fd8cb3fq9v6254nqky6-google-talk-plugin-5.4.2.0.drv
  /nix/store/d13jzak7pp4dyb71l420vn1rg6l7k734-firefox-with-plugins-40.0.3.drv
  /nix/store/ql6blgah6lspzwf1n8dby3mv23zc04l2-sbt-0.13.9.drv
  /nix/store/8i6vsri1sgqlj7gx4fl2j9npr203r8ak-X11-fonts-builder.drv
  /nix/store/zjy5cncncrh7pv8v2dwc5fxph2m49p3v-X11-fonts.drv
  /nix/store/yxyinypqblj2qv80qm1xv5amq6y309sm-system-path.drv
  /nix/store/ay3sxk83qhbcdviagj37qf54gw3ww01j-system-crontab.drv
  /nix/store/bmj7501q0ahb09bpgykq4dxpk0wa65hx-crontabs.drv
  /nix/store/fna82s9jylyys47yqg39a09nzvq5xmzg-fonts.conf.drv
  /nix/store/1v7p581awpm73dbqvyw38py89gr5di1b-unit-polkit.service.drv
  /nix/store/xwrhxpxrgdhzxrlbs7dkppk6ry6ac4lb-dbus-conf.drv
  /nix/store/99gahjsngh7gg64k2q2w7l5knxzfad85-unit-dbus.service.drv
  /nix/store/xkhjr9l3fg7fmcddim9xv1g7ifklp9vx-unit-mpd.service.drv
  /nix/store/9kv5v2j0214ahs455fd72y5h80zx7v9x-xserver.conf.drv
  /nix/store/6hcsqrz6qxrfv4ac544h32yhzjj7x1fh-slim.cfg.drv
  /nix/store/y7bxgnwp8p0mxa54yklzdmh6sm5mz358-unit-display-manager.service.drv
  /nix/store/raa4ph9apk94dpdz0p5ydzbzwwimnrzr-additional-cups-backends.drv
  /nix/store/3lg1p0qqrd8sib1w972cmwvc835i9sw4-cups-progs.drv
  /nix/store/k5zw89n7x6p433r9kccsj2ld119csfq6-etc-file.drv
  /nix/store/n3054q4v9khvxc0c6czn5i4qm37zq1gh-etc-file.drv
  /nix/store/z67ksfaafxcy7h28jci1hxqb6j68kwip-unit-cups.service.drv
  /nix/store/h7b4z981z2zl41m3pgg4n83209qfq5xc-system-units.drv
  /nix/store/s5w0pparlbj3nmb0b6vyw48a92xhnznn-etc-file.drv
  /nix/store/0kddaxw3s6xhwisfwmhifvd9rr9ng38f-etc.drv
  /nix/store/48hyzscjdn04qcpqh0ql7mr8cj6k2l6b-broadcom-sta-6.30.223.248-4.2.drv
  /nix/store/5yb2aavlhkd3yny9hg821ykbdrcrjgci-kernel-modules.drv
  /nix/store/wwy0jds8q53qmjx6d0jnmwfrz6cr6cfk-kernel-modules-shrunk.drv
  /nix/store/fqdc51hhcg235w3fznxl92f1282h23d9-stage-1-init.sh.drv
  /nix/store/bvlxsjp592bcqkf6hg7341hzrlqnww47-initrd.drv
  /nix/store/xx2lvsjxgm2lvcwg6gwrav9jiwmldfzd-nixos-16.03pre68782.54e430a.drv
these paths will be fetched (250.20 MiB download, 767.39 MiB unpacked):
  /nix/store/0g7rmqfr9dffcyphws47qn40sp5jb7ww-openjdk-8u60b24
  /nix/store/47dnfhys2lg77gwaqd4kzkip478a54ln-gst-ffmpeg-0.10.13
  /nix/store/5kiysgqlvj1bav4lsdig18qagwp4a0g1-libcanberra-0.30
  /nix/store/6b00gxasd16i2hnbd3brxcff6sni1s4j-scala-2.11.7
  /nix/store/6z09n9v7lr9yvrss88jp51h3dlal9n1l-emacs-24.5
  /nix/store/8znia9rh4q4adpy585xazlvk041d31xq-pinentry-0.9.5
  /nix/store/b769ca6819hrw9di5z30icwalsp9jkav-vim_configurable-7.4.826
  /nix/store/dc75l5z9a2ygyyff9jxsrsiwxifvd1db-gnupg-2.0.29
  /nix/store/djw5ypfs2g53jgilwzj8243vl1xxpdl0-cups-2.0.4
  /nix/store/dv7iyy7c6f3gjivdz4j7j23dy2h8ydar-ghostscript-9.15
  /nix/store/iazdmmdnm7b0n2q631q1xjxlism1ckyj-ffmpeg-2.7.2
  /nix/store/ksqcmi2dm946yjb0mbdqs4jjdkgm1qmm-gtk+-2.24.28
  /nix/store/mj1jp68djrww4yijqs2kg67yisp4qcil-chromium-45.0.2454.85
  /nix/store/mrfs4pvcb4n4lvh2jy25476ygy5af21r-chromium-45.0.2454.85
  /nix/store/n694qy03na8m8l4fm5p8685vav9dbjlb-mpd-0.19.9
  /nix/store/przrk1zc7piqry30mr9nsig1m3slqd6c-openjdk-8u60b24-jre
  /nix/store/psgrfdiy91bl04shxpl01j7qb63njada-cups-filters-1.0.71
  /nix/store/wh3vh650g53rfvh5ghbbhlb0vpnm5zxs-ffmpeg-0.10.16
  /nix/store/z0k67cl5zcbyg43qz0wmmrrn679jj41g-firefox-40.0.3
download-from-binary-cache.pl: NAR info file ‘http://hydra.nixos.org/aavdh644qh7f0ca8x26is5wqark11635.narinfo’ is signed by unknown key ‘hydra.nixos.org-1’; ignoring
download-from-binary-cache.pl: NAR info file ‘http://hydra.nixos.org/7nc7c92vb7in9bn37rwkyrzk8qgw06rx.narinfo’ is signed by unknown key ‘hydra.nixos.org-1’; ignoring
fetching path ‘/nix/store/djw5ypfs2g53jgilwzj8243vl1xxpdl0-cups-2.0.4’...
fetching path ‘/nix/store/iazdmmdnm7b0n2q631q1xjxlism1ckyj-ffmpeg-2.7.2’...
fetching path ‘/nix/store/przrk1zc7piqry30mr9nsig1m3slqd6c-openjdk-8u60b24-jre’...
building path(s) ‘/nix/store/bf5r7pc8srzrjz1gid2vh845nlaqs45p-broadcom-sta-6.30.223.248-4.2’
fetching path ‘/nix/store/wh3vh650g53rfvh5ghbbhlb0vpnm5zxs-ffmpeg-0.10.16’...
building path(s) ‘/nix/store/g215knj20szfsjd9hfqkzyn4pvmcsfpr-google-talkplugin_5.4.2.0-1_amd64.deb’
unpacking sources
Makefile
lib/
lib/LICENSE.txt
lib/wlc_hybrid.o_shipped

*** Downloading ‘http://cache.nixos.org/nar/1k76z6s2agv6594xsmwm2gds9jx27bbh6ggdrr7b0diw4gs2s969.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/djw5ypfs2g53jgilwzj8243vl1xxpdl0-cups-2.0.4’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Spe
*** Downloading ‘http://cache.nixos.org/nar/11rg6pn49a5cw384kdx8ncp2yd5d2jsjr2vgx8jhhjyzcv75xlny.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/iazdmmdnm7b0n2q631q1xjxlism1ckyj-ffmpeg-2.7.2’...
ed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘http://cache.nixos.org/nar/1892k35jblq0kdj7p2w276c4ilz788mh6p5f7rxvpfjk3bx9nv7d.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/przrk1zc7piqry30mr9nsig1m3slqd6c-openjdk-8u60b24-jre’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘http://cache.nixos.org/nar/016is493vkzd4ryp87hfxs8is9ihnl34h08y52i3qc8icb3wp90z.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wh3vh650g53rfvh5ghbbhlb0vpnm5zxs-ffmpeg-0.10.16’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0src/
src/common/
src/common/include/
src/common/include/proto/
src/common/include/proto/802.11.h
src/common/include/proto/bcmevent.h
src/common/include/proto/bcmeth.h
src/common/include/proto/ethernet.h
src/common/include/proto/ieee80211_radiotap.h
src/common/include/proto/802.1d.h
src/common/include/proto/wpa.h
src/common/include/proto/bcmip.h
src/include/
src/include/packed_section_end.h
src/include/bcmutils.h
src/include/packed_section_start.h
src/include/bcmdefs.h
src/include/epivers.h
src/include/pcicfg.h
src/include/bcmcrypto/
src/include/bcmcrypto/tkhash.h
src/include/siutils.h
src/include/wlioctl.h
src/include/linux_osl.h
src/include/bcmendian.h
src/include/linuxver.h
src/include/osl.h
src/include/typedefs.h
src/shared/
src/shared/bcmwifi/
src/shared/bcmwifi/include/
src/shared/bcmwifi/include/bcmwifi_rates.h
src/shared/bcmwifi/include/bcmwifi_channels.h
src/shared/linux_osl.c
src/wl/
src/wl/sys/
src/wl/sys/wl_linux.c
src/wl/sys/wlc_key.h
src/wl/sys/wlc_utils.h
src/wl/sys/wl_iw.c
src/wl/sys/wlc_types.h
src/wl/sys/wl_export.h
src/wl/sys/wlc_ethereal.h
src/wl/sys/wl_iw.h
src/wl/sys/wlc_wowl.h
src/wl/sys/wl_cfg80211_hybrid.h
src/wl/sys/wl_linux.h
src/wl/sys/wl_cfg80211_hybrid.c
src/wl/sys/wl_dbg.h
src/wl/sys/wlc_pub.h
patching sources
applying patch /nix/store/1x0famv0lh5sm6snqp24yx2zl9wf6nsz-license.patch
patching file src/wl/sys/wl_linux.c
Hunk #1 succeeded at 148 (offset -23 lines).
applying patch /nix/store/6pffh4h8kpd87fr2z4047x938nhr9lcd-linux-recent.patch
patching file src/wl/sys/wl_cfg80211_hybrid.c
patching file src/wl/sys/wl_dbg.h
patching file src/wl/sys/wl_linux.c
Hunk #1 succeeded at 880 (offset 2 lines).
Hunk #2 succeeded at 1272 (offset 2 lines).
Hunk #3 succeeded at 1310 (offset 2 lines).
Hunk #4 succeeded at 1659 (offset 2 lines).
Hunk #5 succeeded at 2161 (offset 2 lines).
Hunk #6 succeeded at 2459 (offset 2 lines).
Hunk #7 succeeded at 2541 (offset 2 lines).
Hunk #8 succeeded at 2672 (offset 2 lines).
Hunk #9 succeeded at 3000 (offset 2 lines).
Hunk #10 succeeded at 3234 (offset 2 lines).
Hunk #11 succeeded at 3313 (offset 2 lines).
Hunk #12 succeeded at 3327 (offset 2 lines).
Hunk #13 succeeded at 3356 (offset 2 lines).
applying patch /nix/store/2m9lvi88kwm3n1mka728zpva8nb54ybs-gcc.patch
patching file Makefile
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash KBASE=/nix/store/kqd3h8p1v9mn95d5i6brznkzrir7pm0k-linux-4.2-dev/lib/modules/4.2.0   
KBUILD_NOPEDANTIC=1 make -C /nix/store/kqd3h8p1v9mn95d5i6brznkzrir7pm0k-linux-4.2-dev/lib/modules/4.2.0/build M=`pwd`
make[1]: Entering directory '/nix/store/kqd3h8p1v9mn95d5i6brznkzrir7pm0k-linux-4.2-dev/lib/modules/4.2.0/build'

trying http://dl.google.com/linux/talkplugin/deb/pool/main/g/google-talkplugin/google-talkplugin_5.4.2.0-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0CFG80211 API is prefered for this kernel version
Using CFG80211 API
  LD      /tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/built-in.o
  CC [M]  /tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/src/shared/linux_osl.o

  0 26.0M    0  189k    0     0   224k      0  0:01:58 --:--:--  0:01:58  224k
  7 7824k    7  604k    0     0  1118k      0  0:00:06 --:--:--  0:00:06 1160k
  3 3944k    3  145k    0     0   176k      0  0:00:22 --:--:--  0:00:22  176k
  3 6138k    3  194k    0     0   223k      0  0:00:27 --:--:--  0:00:27  223k
  3 7047k    3  229k    0     0   261k      0  0:00:26 --:--:--  0:00:26  261k  CC [M]  /tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/src/wl/sys/wl_linux.o
  CC [M]  /tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/src/wl/sys/wl_iw.o
  CC [M]  /tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/src/wl/sys/wl_cfg80211_hybrid.o
/tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/src/wl/sys/wl_cfg80211_hybrid.c: In function 'wl_notify_connect_status':
/tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/src/wl/sys/wl_cfg80211_hybrid.c:2075:4: error: too few arguments to function 'cfg80211_disconnected'
    cfg80211_disconnected(ndev, 0, NULL, 0, GFP_KERNEL);
    ^
In file included from /tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/src/wl/sys/wl_cfg80211_hybrid.c:33:0:
/nix/store/kqd3h8p1v9mn95d5i6brznkzrir7pm0k-linux-4.2-dev/lib/modules/4.2.0/source/include/net/cfg80211.h:4584:6: note: declared here
 void cfg80211_disconnected(struct net_device *dev, u16 reason,
      ^
/nix/store/kqd3h8p1v9mn95d5i6brznkzrir7pm0k-linux-4.2-dev/lib/modules/4.2.0/source/scripts/Makefile.build:258: recipe for target '/tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/src/wl/sys/wl_cfg80211_hybrid.o' failed
make[4]: *** [/tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta/src/wl/sys/wl_cfg80211_hybrid.o] Error 1
/nix/store/kqd3h8p1v9mn95d5i6brznkzrir7pm0k-linux-4.2-dev/lib/modules/4.2.0/source/Makefile:1386: recipe for target '_module_/tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta' failed
make[3]: *** [_module_/tmp/nix-build-broadcom-sta-6.30.223.248-4.2.drv-0/broadcom-sta] Error 2
Makefile:146: recipe for target 'sub-make' failed
make[2]: *** [sub-make] Error 2
Makefile:24: recipe for target '__sub-make' failed
make[1]: *** [__sub-make] Error 2
make[1]: Leaving directory '/nix/store/kqd3h8p1v9mn95d5i6brznkzrir7pm0k-linux-4.2-dev/lib/modules/4.2.0/build'
Makefile:142: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/48hyzscjdn04qcpqh0ql7mr8cj6k2l6b-broadcom-sta-6.30.223.248-4.2.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/5yb2aavlhkd3yny9hg821ykbdrcrjgci-kernel-modules.drv’: 1 dependencies couldn't be built
killing process 4001
killing process 4002
killing process 4011
killing process 4000
cannot build derivation ‘/nix/store/xx2lvsjxgm2lvcwg6gwrav9jiwmldfzd-nixos-16.03pre68782.54e430a.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xx2lvsjxgm2lvcwg6gwrav9jiwmldfzd-nixos-16.03pre68782.54e430a.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9948
