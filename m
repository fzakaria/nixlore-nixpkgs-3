From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptsetup broken in extra-utils @ master
Date: Sat, 28 Mar 2015 12:02:22 +0000
Message-ID: <7045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7045
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of a639c710aebe51b395154d7694547ccd1009426f, the following is observed during rebuild switch:

```
strip:/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/fsck.xfs: File format not recognized
unpacking sources
unpacking source archive /nix/store/mp2jvkwvd9n1bcr343ylj6zvllhlhx4b-ceph
source root is ghc-7.8.4
patching sources
configuring
configure flags: --prefix=/nix/store/rnxk1a1bz4rgy1rw4973blbfp9f0ic89-ghc-7.8.4  
source root is graphviz-2.38.0
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/ata_id...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/ata_id’
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/blkid...
patching sources
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/busybox...
applying patch /nix/store/1fh0r1wdkjq72saaxd98fnfdgjpk6k0i-0001-vimdot-lookup-vim-in-PATH.patch
checking for gfind... no
checking for find... /nix/store/mkig1pnpgyz686fc4p6b19rvpmjk2w9v-findutils-4.4.2/bin/find
patching file plugin/xlib/vimdot.sh
applying patch /nix/store/qlj9chwhfjf6ysif503yh6crz9vk8kp9-cve-2014-9157.patch
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/cdrom_id...
patching file lib/cgraph/scan.l
checking for sort... warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/cdrom_id’
/nix/store/ym4xn5j5nkxrcg5wfmdkfnj4jrfs16f1-coreutils-8.23/bin/sort
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/cryptsetup...
configuring
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/dmsetup...
warning: working around a Linux kernel bug by creating a hole of 2101248 bytes in ‘/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/dmsetup’
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/e2fsck...
fixing libtool script ./config/ltmain.sh
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/fsck.xfs...
not an ELF executable
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/kmod...
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/lvm...
warning: working around a Linux kernel bug by creating a hole of 2215936 bytes in ‘/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/lvm’
fixing libtool script ./libltdl/config/ltmain.sh
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/mdadm...
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/scsi_id...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/scsi_id’
checking for ghc... /nix/store/z60bzpbvs1pagg0xjqqf3502nxq1y8h3-ghc-7.4.2-binary/bin/ghc
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/systemd-udevd...
checking version of ghc... warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/systemd-udevd’
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/tune2fs...
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/hgkcq2jqqpc91bbskw607xaih9j68az8-graphviz-2.38.0 --with-pngincludedir=/nix/store/wyd9x10vkgsz2d5l78drpz16rg6abs02-libpng-1.6.16/include --with-pnglibdir=/nix/store/wyd9x10vkgsz2d5l78drpz16rg6abs02-libpng-1.6.16/lib --with-jpegincludedir=/nix/store/4ayb44dmdxpy95c18x43kdszygl3jjw8-libjpeg-turbo-1.4.0/include --with-jpeglibdir=/nix/store/4ayb44dmdxpy95c18x43kdszygl3jjw8-libjpeg-turbo-1.4.0/lib --with-expatincludedir=/nix/store/04bwp989fr1wsbp2yypwvvajf9lpwsvk-expat-2.1.0/include --with-expatlibdir=/nix/store/04bwp989fr1wsbp2yypwvvajf9lpwsvk-expat-2.1.0/lib --without-x 
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/udevadm...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/udevadm’
patching /nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/v4l_id...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/v4l_id’
testing patched programs...
hello world
BusyBox v1.22.1 () multi-call binary.
217
7.4.2
Library version:   1.02.95 (2015-03-24)
./man-pages.xml validates
  LVM version:     2.02.118(2) (2015-03-24)
mdadm - v3.3.2 - 21st August 2014
/nix/store/296l8f80sr8rvkv13anj2mphdlvx6n62-extra-utils/bin/cryptsetup: error while loading shared libraries: libgcrypt.so.20: cannot open shared object file: No such file or directory
builder for `/nix/store/w9s983gypzvx2dvxgpz8x0ammb9bi7a1-extra-utils.drv' failed with exit code 127
building path(s) `/nix/store/4ghgc3nxvj3ca70g70xb1fab8fm5b708-libmpc-1.0.1'
cannot build derivation `/nix/store/c85ljl3h5adpi8iwass3fyjardag21a5-stage-1-init.sh.drv': 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7045
