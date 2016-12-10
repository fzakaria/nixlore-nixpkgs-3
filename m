From: "thearchitect" <thearchitect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error enabling libvirtd
Date: Sat, 10 Dec 2016 17:04:38 +0000
Message-ID: <21011.c266222856@nixpkgs.nixlore.dev>
In-Reply-To: <21011@nixpkgs.nixlore.dev>
References: <21011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21011#issuecomment-266222856
X-GitHub-Login: thearchitect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

danbst, there is no overrides in my config.
You can look at my [full config](https://gist.github.com/thearchitect/959f3c05c486bbb4e35244e800249ad1).

BTW same error with qemu.

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/f5spla6460gr3sbi2mh7wj5hywqkag0j-qemu-2.7.0.drv
  /nix/store/s75jqqga8xmr3171z3cp9k5a05z8sgfz-system-path.drv
  /nix/store/bgh517f9hlm8i2lss3n9z1lcna1ifr20-dbus-conf.drv
  /nix/store/d6bwsf769lpi04vibjbldp451nnpjad0-unit-dbus.service.drv
  /nix/store/388xvzpaj8jxxhbf0hgfzzlcahasckfh-user-units.drv
  /nix/store/3h8fifkyza64hin23hc04q9mn9yhy53c-unit-polkit.service.drv
  /nix/store/qxknxgs8sq35d21bzn3yv59bqm6ys6xx-unit-dbus.service.drv
  /nix/store/nam5pn57fbg1831jigr7fzwpm10dg2jq-system-units.drv
  /nix/store/4svzlllx4v9gjn0dnapq5dn1l70nbr78-etc.drv
  /nix/store/wspkkylqfrvlky8sx87zd61mgg8hk67f-nixos-system-zion-16.09.1229.f52eaf4.drv
building path(s) ‘/nix/store/lqjhhh9xi9zssai10f9g1dpwmzzvqi16-qemu-2.7.0’
unpacking sources
unpacking source archive /nix/store/1sx8xr9mpzn2nrn04wd5js229byknhv5-qemu-2.7.0.tar.bz2
source root is qemu-2.7.0
setting SOURCE_DATE_EPOCH to timestamp 1472830593 of file qemu-2.7.0/roms/vgabios/vgatables.h
patching sources
applying patch /nix/store/x5ybizh5y9233lq0zilxlm8ixqfwigw7-no-etc-install.patch
patching file Makefile
Hunk #1 succeeded at 462 with fuzz 2 (offset 44 lines).
applying patch /nix/store/13nwm2sx5sqqzjys7nwiv3kxr9y0iksc-net-vmxnet-initialise-local-tx-descriptor-CVE-2016-6836.patch
patching file hw/net/vmxnet3.c
applying patch /nix/store/a0rwrypdfr992m3nb6d17iv72680xziq-scsi-mptconfig-fix-an-assert-expression-CVE-2016-7157.patch
patching file hw/scsi/mptconfig.c
applying patch /nix/store/6kljglklk2l8bi1q8rlzzw8p96fwb7cx-scsi-mptconfig-fix-misuse-of-MPTSAS_CONFIG_PACK-CVE-2016-7157.patch
patching file hw/scsi/mptconfig.c
applying patch /nix/store/w9f8xvc8k8wc2q7ipqvgcpzghjhhij8j-scsi-mptsas-use-g_new0-to-allocate-MPTSASRequest-obj-CVE-2016-7423.patch
patching file hw/scsi/mptsas.c
applying patch /nix/store/v71q9p7kyjinrv9mw7rkrbilwdaa9jf2-scsi-pvscsi-check-page-count-while-initialising-descriptor-rings-CVE-2016-7155.patch
patching file hw/scsi/vmw_pvscsi.c
applying patch /nix/store/pc9fjfvh53mkij0k8x2d6lmj11m3i1mx-scsi-pvscsi-limit-loop-to-fetch-SG-list-CVE-2016-7156.patch
patching file hw/scsi/vmw_pvscsi.c
applying patch /nix/store/v4b49d6wczai0q80c0jdj04gw4mpm233-scsi-pvscsi-limit-process-IO-loop-to-ring-size-CVE-2016-7421.patch
patching file hw/scsi/vmw_pvscsi.c
applying patch /nix/store/qganq51bdgbdcghyc8x9x8km3lz6pk0z-usb-xhci-fix-memory-leak-in-usb_xhci_exit-CVE-2016-7466.patch
patching file hw/usb/hcd-xhci.c
Hunk #1 succeeded at 3709 (offset -6 lines).
applying patch /nix/store/7rksfw2h2mzm855ip29xhac1kg22sr0v-virtio-add-check-for-descriptor-s-mapped-address-CVE-2016-7422.patch
patching file hw/virtio/virtio.c
Hunk #1 succeeded at 473 (offset -22 lines).
applying patch /nix/store/pihh0jdiq4bbm41ks9av4fyfv9w5ndly-qemu-CVE-2016-8909.patch
patching file hw/audio/intel-hda.c
applying patch /nix/store/pyn1lklvm6shq02q38ncafxhkf7kjm27-qemu-CVE-2016-8910.patch
patching file hw/net/rtl8139.c
applying patch /nix/store/w2k3as23nkf7fl70i0wdsi9qfchzg43j-qemu-CVE-2016-9103.patch
patching file hw/9pfs/9p.c
Hunk #1 succeeded at 3268 (offset -14 lines).
applying patch /nix/store/z5ch5gqgz03ncsf00kaafd6qp91v9i0r-qemu-CVE-2016-9104.patch
patching file hw/9pfs/9p.c
Hunk #1 succeeded at 1628 (offset -9 lines).
Hunk #2 succeeded at 1965 (offset -11 lines).
applying patch /nix/store/zkb3ijylmbb32p1p8fxrsm0ygggf3367-qemu-CVE-2016-9105.patch
patching file hw/9pfs/9p.c
Hunk #1 succeeded at 2394 (offset -19 lines).
applying patch /nix/store/hvdnxczqc56jbyf4f7vkrmip60h9xc1m-qemu-CVE-2016-9106.patch
patching file hw/9pfs/9p.c
Hunk #1 succeeded at 2071 (offset -19 lines).
applying patch /nix/store/fni3gmx8y4rb1hkx0q5cllvmy06xajmy-qemu-CVE-2016-7994.patch
patching file hw/display/virtio-gpu.c
applying patch /nix/store/h0kmp1szg3khqr7hnidiyd0fp74dbpdg-qemu-CVE-2016-8668.patch
patching file hw/net/rocker/rocker.c
applying patch /nix/store/4n8wc91hrin2f3j8qmidjpvimpy0p9rc-qemu-CVE-2016-7907.patch
patching file hw/net/mcf_fec.c
applying patch /nix/store/fj5mmg4g7fszjp8ljancf3a9nk3628lj-CVE-2016-9102.patch
patching file hw/9pfs/9p.c
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/28wl3f34vfjpw0y5809bgr6382wqdscf-bash-4.3-p48/bin/bash    
Please call configure before running make!
make: *** [Makefile:47: config-host.mak] Error 1
builder for ‘/nix/store/f5spla6460gr3sbi2mh7wj5hywqkag0j-qemu-2.7.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/s75jqqga8xmr3171z3cp9k5a05z8sgfz-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wspkkylqfrvlky8sx87zd61mgg8hk67f-nixos-system-zion-16.09.1229.f52eaf4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wspkkylqfrvlky8sx87zd61mgg8hk67f-nixos-system-zion-16.09.1229.f52eaf4.drv’ failed
```
