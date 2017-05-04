From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Same Kernel installed again?
Date: Thu, 04 May 2017 23:26:19 +0000
Message-ID: <25513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25513
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seams that the same kernel got installed again.

That seams not to be necessary and should not happen.

### Steps to reproduce

1. Check kernel version

```
# uname -a
Linux atomic 4.9.25 #1-NixOS SMP Thu Apr 27 07:11:26 UTC 2017 x86_64 GNU/Linux
```

2. make upgrade

```
# nixos-rebuild switch --upgrade
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/17.03/nixos-17.03.1098.a162c6c828/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/17.03/nixos-17.03.1098.a162c6c828/nixexprs.tar.xz’... [1631/9180 KiB, 1628.9 KiB/s]
unpacking channels...
created 2 symlinks in user environment
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/2w0c8r7w24f7zp0va8v8kvwid6p001q0-etc-nixos.conf.drv
  /nix/store/igif9ry3b57909hhy93d8zw8bjp97vhk-system-path.drv
  /nix/store/2yvhij0i9w6p20gnib9xa8p8nj07px4p-dbus-1.drv
  /nix/store/644grbnb6bxznbf03qrl45f95h8pixfl-system-crontab.drv
  /nix/store/khj7gcffd3nkzxf9gm9275l856n2z4l1-kernel-modules-shrunk.drv
  /nix/store/6yh3727g9zjkl69lphg0did3vfjgdxh6-stage-1-init.sh.drv
  /nix/store/a5id9l9b5w5d80gsjb1aj9k2sby4jf6x-unit-polkit.service.drv
  /nix/store/bxf96qy0a735gxp457j32kplg7xkcsgc-unit-systemd-fsck-.service.drv
  /nix/store/da8dk76fyj1bagqh6bgqbn7095mfr6ca-etc-os-release.drv
  /nix/store/icgfxh98b9r8gw33l07vp7xmpyj59p5v-initrd.drv
  /nix/store/knlgdd19mkiif6iw9y7cw6dgn4ld9ndc-issue.drv
  /nix/store/kypy6q3xnlmywpfiz2gl7gcv8cr9a1a3-unit-dbus.service.drv
  /nix/store/q2zr3ay6pj49p41w1k6zdk7xhrf32sak-user-units.drv
  /nix/store/sx9cpz3ahsraf2nj361803q7zxf2dgwg-crontabs.drv
  /nix/store/wfmsyn2sbn625j8sg309mzj50q7zjq9c-system-units.drv
  /nix/store/p9bhl17yqmk28c3j3gcvw3gqxv08z8xy-etc.drv
  /nix/store/vpliqqkrs22m1nsmb03vg76qz4dmx5ab-nixos-system-atomic-17.03.1098.a162c6c828.drv
these paths will be fetched (47.38 MiB download, 55.77 MiB unpacked):
  /nix/store/7xp1bkxynw8z12q3y9ck45724zicgwbh-nixos-version
  /nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules
  /nix/store/qccy5p8rqs8vx2lpqh8q8f0haqh6x94g-linux-4.9.25
  /nix/store/wp11ah1dfyn8p88jaxdjabczabiqr1vq-firmware
fetching path ‘/nix/store/qccy5p8rqs8vx2lpqh8q8f0haqh6x94g-linux-4.9.25’...
building path(s) ‘/nix/store/hb0fl8q14d5ydpg9qmiw3nm0jr5v1rk9-etc-os-release’

*** Downloading ‘https://cache.nixos.org/nar/0z31m9mh3y663n35yk7ig1q735krkx58sdpa1nf24jfk5irlgz39.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/qccy5p8rqs8vx2lpqh8q8f0haqh6x94g-linux-4.9.25’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fetching path ‘/nix/store/7xp1bkxynw8z12q3y9ck45724zicgwbh-nixos-version’...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0vx1s7dhhm72knhi4gzbymwmjggh2p2zkmig3sm06x9c7yricrmk.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/7xp1bkxynw8z12q3y9ck45724zicgwbh-nixos-version’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   384  100   384    0     0    845      0 --:--:-- --:--:-- --:--:--   845

building path(s) ‘/nix/store/khcibr3v4qvdz6wyv959083ifbrlqrl4-issue’
building path(s) ‘/nix/store/jyq0pwfw7izcslyk77ipg0cz8zafzb4k-system-path’
 28 47.3M   28 13.7M    0     0  6700k      0  0:00:07  0:00:02  0:00:05 6698kcreated 5357 symlinks in user environment
install-info: warning: no info dir entry in `/nix/store/jyq0pwfw7izcslyk77ipg0cz8zafzb4k-system-path/share/info/time.info'
building path(s) ‘/nix/store/l8firmw3h5i7rp6mnzkspfm78cbxdx6r-dbus-1’
building path(s) ‘/nix/store/am8mq4ap9kx9p25jf1s7xzgqfwjancgb-system-crontab’
building path(s) ‘/nix/store/smrsjldi0wikrswka1cqb0z1vxjw8s93-unit-dbus.service’
building path(s) ‘/nix/store/18xksgy75bv12dfp7rbyydzl266lx0zy-crontabs’
building path(s) ‘/nix/store/h35xi0cpz8v7sddvjvvdj89hxhrziibi-unit-polkit.service’
building path(s) ‘/nix/store/c2v0h6v2dgj2bql77rbph8aq1g0247cw-unit-systemd-fsck-.service’
building path(s) ‘/nix/store/ig6njvdgq5dkqd53pmy5jin4kdzghzy6-user-units’
 55 47.3M   55 26.4M    0     0  8823k      0  0:00:05  0:00:03  0:00:02 8823kbuilding path(s) ‘/nix/store/ssvls60j5f4ip1h50lkwdnyfh5mq6jb6-system-units’
100 47.3M  100 47.3M    0     0   9.9M      0  0:00:04  0:00:04 --:--:-- 10.1M

fetching path ‘/nix/store/wp11ah1dfyn8p88jaxdjabczabiqr1vq-firmware’...
fetching path ‘/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules’...

*** Downloading ‘https://cache.nixos.org/nar/16qvryvkqmm9gmaj98gh95x06v3c3snvlhlwzmdih8hiba31n7ra.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wp11ah1dfyn8p88jaxdjabczabiqr1vq-firmware’...

*** Downloading ‘https://cache.nixos.org/nar/09wy3yqjsnwc9dywmxfbkd3gddwzmmj4vr25gxa5wf2d9559iii7.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   264  100   264    0     0    469      0 --:--:-- --:--:-- --:--:--   469
100   684  100   684    0     0   1164      0 --:--:-- --:--:-- --:--:--  1165

building path(s) ‘/nix/store/vdhngr23llvla8h45km744jrwmcykr7y-kernel-modules-shrunk’

building path(s) ‘/nix/store/wk7i9a2ddyvp66biq8wxrc3cc5wfj6xp-etc-nixos.conf’
kernel version is 4.9.25
root module: virtio_net
building path(s) ‘/nix/store/1pb57ybdsydbr3gbydp52aga8bcqc3k4-etc’
root module: virtio_pci
root module: virtio_blk
root module: virtio_scsi
root module: 9p
root module: 9pnet_virtio
root module: ata_piix
root module: uhci_hcd
root module: virtio_pci
root module: sd_mod
root module: sr_mod
root module: md_mod
root module: raid0
root module: raid1
root module: raid456
root module: ext2
root module: ext3
root module: ext4
root module: ahci
root module: sata_nv
root module: sata_via
root module: sata_sis
root module: sata_uli
root module: ata_piix
root module: pata_marvell
root module: sd_mod
root module: sr_mod
root module: ide_cd
modprobe: FATAL: Module ide_cd not found in directory /nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25
root module: ide_disk
modprobe: FATAL: Module ide_disk not found in directory /nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25
root module: ide_generic
modprobe: FATAL: Module ide_generic not found in directory /nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25
root module: mmc_block
root module: uhci_hcd
root module: ehci_hcd
root module: ehci_pci
root module: ohci_hcd
root module: ohci_pci
root module: xhci_hcd
root module: xhci_pci
root module: usbhid
root module: hid_generic
root module: hid_lenovo
root module: hid_apple
root module: hid_logitech_dj
root module: hid_lenovo_tpkbd
modprobe: FATAL: Module hid_lenovo_tpkbd not found in directory /nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25
root module: hid_roccat
root module: pcips2
root module: atkbd
root module: i8042
root module: i8042
root module: scsi_wait_scan
modprobe: FATAL: Module scsi_wait_scan not found in directory /nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25
root module: rtc_cmos
root module: virtio_balloon
root module: virtio_console
root module: virtio_rng
root module: dm_mod
closure:
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/virtio/virtio.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/virtio/virtio_ring.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/net/virtio_net.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/virtio/virtio_pci.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/block/virtio_blk.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/scsi/scsi_mod.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/scsi/virtio_scsi.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/fs/fscache/fscache.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/net/9p/9pnet.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/fs/9p/9p.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/net/9p/9pnet_virtio.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/libata.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/ata_piix.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/usb/common/usb-common.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/usb/core/usbcore.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/usb/host/ehci-hcd.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/usb/host/ehci-pci.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/usb/host/uhci-hcd.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/scsi/sd_mod.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/cdrom/cdrom.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/scsi/sr_mod.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/md/md-mod.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/md/raid0.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/md/raid1.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/lib/raid6/raid6_pq.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/crypto/async_tx/async_tx.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/crypto/xor.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/crypto/async_tx/async_xor.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/crypto/async_tx/async_pq.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/arch/x86/crypto/crc32c-intel.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/crypto/crc32c_generic.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/lib/libcrc32c.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/crypto/async_tx/async_raid6_recov.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/crypto/async_tx/async_memcpy.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/md/raid456.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/fs/mbcache.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/fs/ext2/ext2.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/fs/crypto/fscrypto.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/fs/jbd2/jbd2.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/lib/crc16.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/fs/ext4/ext4.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/libahci.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/ahci.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/sata_nv.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/sata_via.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/pata_sis.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/sata_sis.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/sata_uli.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/ata/pata_marvell.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/mmc/core/mmc_core.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/mmc/card/mmc_block.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/usb/host/ohci-hcd.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/usb/host/ohci-pci.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/usb/host/xhci-hcd.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/usb/host/xhci-pci.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/hid/hid.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/hid/usbhid/usbhid.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/hid/hid-generic.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/leds/led-class.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/hid/hid-lenovo.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/hid/hid-apple.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/hid/hid-logitech-dj.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/hid/hid-roccat.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/input/serio/serio.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/input/serio/pcips2.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/input/serio/libps2.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/input/keyboard/atkbd.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/input/serio/i8042.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/rtc/rtc-cmos.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/virtio/virtio_balloon.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/char/virtio_console.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/char/hw_random/rng-core.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/char/hw_random/virtio-rng.ko.xz
/nix/store/ilq6gvv1bq0z379v6v0xaqdqzbz6h66n-kernel-modules/lib/modules/4.9.25/kernel/drivers/md/dm-mod.ko.xz
depmod: WARNING: could not open /nix/store/vdhngr23llvla8h45km744jrwmcykr7y-kernel-modules-shrunk/lib/modules/4.9.25/modules.order: No such file or directory
depmod: WARNING: could not open /nix/store/vdhngr23llvla8h45km744jrwmcykr7y-kernel-modules-shrunk/lib/modules/4.9.25/modules.builtin: No such file or directory
building path(s) ‘/nix/store/mjx4li2dpqqbq8svdx1ii9jzp3gf894g-stage-1-init.sh’
building path(s) ‘/nix/store/72pwhj5jvxm4lscv90csxxv7vqbbrj8s-initrd’
31316 blocks
building path(s) ‘/nix/store/ihr37mik1rpmgr9wyjki9qbrazm7b005-nixos-system-atomic-17.03.1098.a162c6c828’
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
reloading the following units: dbus.service
the following new units were started: systemd-vconsole-setup.service
```

3. reboot

4. check kernel version

```
# uname -a
Linux atomic 4.9.25 #1-NixOS SMP Thu Apr 27 07:11:26 UTC 2017 x86_64 GNU/Linux
```

## Technical details

* System: NixOS 17.03.1098.a162c6c828 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1098.a162c6c828"
* Config: https://github.com/davidak/nixos-config/blob/master/atomic/configuration.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25513
