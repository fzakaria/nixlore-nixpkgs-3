From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging dracut
Date: Fri, 17 Jan 2020 04:14:19 +0000
Message-ID: <77858.c575456696@nixpkgs.nixlore.dev>
In-Reply-To: <77858@nixpkgs.nixlore.dev>
References: <77858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77858#issuecomment-575456696
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #72055. This now works.
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;
stdenv.mkDerivation rec {
  name = "dracut";
  src = ./.;
  nativeBuildInputs = [
    pkg-config
    kmod
    asciidoc
    libxslt
    docbook5
    docbook_xsl
    docbook_xsl_ns
  ];
  preConfigure = ''
    patchShebangs ./configure
  '';
}
```
Inside the `./result` we have:
```
result
├── bin
│   ├── dracut
│   ├── dracut-catimages
│   ├── lsinitrd
│   └── mkinitrd
├── etc
│   ├── dracut.conf
│   └── dracut.conf.d
├── lib
│   ├── dracut
│   │   ├── dracut.conf.d
│   │   ├── dracut-functions -> dracut-functions.sh
│   │   ├── dracut-functions.sh
│   │   ├── dracut-initramfs-restore
│   │   ├── dracut-init.sh
│   │   ├── dracut-install
│   │   ├── dracut-logger.sh
│   │   ├── dracut-version.sh
│   │   ├── modules.d
│   │   │   ├── 00bash
│   │   │   │   └── module-setup.sh
│   │   │   ├── 00bootchart
│   │   │   │   └── module-setup.sh
│   │   │   ├── 00dash
│   │   │   │   └── module-setup.sh
│   │   │   ├── 00mksh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 00systemd
│   │   │   │   └── module-setup.sh
│   │   │   ├── 00warpclock
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── warpclock.sh
│   │   │   ├── 01fips
│   │   │   │   ├── fips-boot.sh
│   │   │   │   ├── fips-load-crypto.sh
│   │   │   │   ├── fips-noboot.sh
│   │   │   │   ├── fips.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 01systemd-initrd
│   │   │   │   └── module-setup.sh
│   │   │   ├── 02caps
│   │   │   │   ├── caps.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── README
│   │   │   ├── 02systemd-networkd
│   │   │   │   └── module-setup.sh
│   │   │   ├── 03modsign
│   │   │   │   ├── load-modsign-keys.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 03rescue
│   │   │   │   └── module-setup.sh
│   │   │   ├── 04watchdog
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── watchdog.sh
│   │   │   │   └── watchdog-stop.sh
│   │   │   ├── 05busybox
│   │   │   │   └── module-setup.sh
│   │   │   ├── 06rngd
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── rngd.service
│   │   │   ├── 10i18n
│   │   │   │   ├── 10-console.rules
│   │   │   │   ├── console_init.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── parse-i18n.sh
│   │   │   │   └── README
│   │   │   ├── 30convertfs
│   │   │   │   ├── convertfs.sh
│   │   │   │   ├── do-convertfs.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 35network-legacy
│   │   │   │   ├── dhclient.conf
│   │   │   │   ├── dhclient-script.sh
│   │   │   │   ├── ifup.sh
│   │   │   │   ├── kill-dhclient.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── net-genrules.sh
│   │   │   │   ├── parse-bond.sh
│   │   │   │   ├── parse-bridge.sh
│   │   │   │   ├── parse-ibft.sh
│   │   │   │   ├── parse-ifname.sh
│   │   │   │   ├── parse-ip-opts.sh
│   │   │   │   ├── parse-team.sh
│   │   │   │   └── parse-vlan.sh
│   │   │   ├── 35network-manager
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── nm-config.sh
│   │   │   │   └── nm-run.sh
│   │   │   ├── 40network
│   │   │   │   ├── dhcp-root.sh
│   │   │   │   ├── ifname-genrules.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── net-lib.sh
│   │   │   │   └── netroot.sh
│   │   │   ├── 45ifcfg
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── write-ifcfg.sh
│   │   │   ├── 45url-lib
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── url-lib.sh
│   │   │   ├── 50drm
│   │   │   │   └── module-setup.sh
│   │   │   ├── 50gensplash
│   │   │   │   ├── gensplash-emergency.sh
│   │   │   │   ├── gensplash-newroot.sh
│   │   │   │   ├── gensplash-pretrigger.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── README
│   │   │   ├── 50plymouth
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── plymouth-emergency.sh
│   │   │   │   ├── plymouth-newroot.sh
│   │   │   │   ├── plymouth-populate-initrd.sh
│   │   │   │   └── plymouth-pretrigger.sh
│   │   │   ├── 80cms
│   │   │   │   ├── cmsifup.sh
│   │   │   │   ├── cmssetup.sh
│   │   │   │   ├── cms-write-ifcfg.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 80lvmmerge
│   │   │   │   ├── lvmmerge.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── README.md
│   │   │   ├── 81cio_ignore
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-cio_accept.sh
│   │   │   ├── 90btrfs
│   │   │   │   ├── 80-btrfs.rules
│   │   │   │   ├── btrfs_device_ready.sh
│   │   │   │   ├── btrfs_finished.sh
│   │   │   │   ├── btrfs_timeout.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 90crypt
│   │   │   │   ├── crypt-cleanup.sh
│   │   │   │   ├── crypt-lib.sh
│   │   │   │   ├── cryptroot-ask.sh
│   │   │   │   ├── crypt-run-generator.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── parse-crypt.sh
│   │   │   │   ├── parse-keydev.sh
│   │   │   │   └── probe-keydev.sh
│   │   │   ├── 90dm
│   │   │   │   ├── 11-dm.rules
│   │   │   │   ├── 59-persistent-storage-dm.rules
│   │   │   │   ├── dm-pre-udev.sh
│   │   │   │   ├── dm-shutdown.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 90dmraid
│   │   │   │   ├── 61-dmraid-imsm.rules
│   │   │   │   ├── dmraid.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-dm.sh
│   │   │   ├── 90dmsquash-live
│   │   │   │   ├── apply-live-updates.sh
│   │   │   │   ├── checkisomd5@.service
│   │   │   │   ├── dmsquash-generator.sh
│   │   │   │   ├── dmsquash-live-genrules.sh
│   │   │   │   ├── dmsquash-liveiso-genrules.sh
│   │   │   │   ├── dmsquash-live-root.sh
│   │   │   │   ├── iso-scan.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── parse-dmsquash-live.sh
│   │   │   │   └── parse-iso-scan.sh
│   │   │   ├── 90dmsquash-live-ntfs
│   │   │   │   └── module-setup.sh
│   │   │   ├── 90kernel-modules
│   │   │   │   ├── insmodpost.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-kernel.sh
│   │   │   ├── 90kernel-modules-extra
│   │   │   │   └── module-setup.sh
│   │   │   ├── 90kernel-network-modules
│   │   │   │   └── module-setup.sh
│   │   │   ├── 90livenet
│   │   │   │   ├── fetch-liveupdate.sh
│   │   │   │   ├── livenet-generator.sh
│   │   │   │   ├── livenetroot.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-livenet.sh
│   │   │   ├── 90lvm
│   │   │   │   ├── 64-lvm.rules
│   │   │   │   ├── lvm_scan.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-lvm.sh
│   │   │   ├── 90mdraid
│   │   │   │   ├── 59-persistent-storage-md.rules
│   │   │   │   ├── 65-md-incremental-imsm.rules
│   │   │   │   ├── mdmon-pre-shutdown.sh
│   │   │   │   ├── mdmon-pre-udev.sh
│   │   │   │   ├── md-noddf.sh
│   │   │   │   ├── md-noimsm.sh
│   │   │   │   ├── mdraid-cleanup.sh
│   │   │   │   ├── mdraid-needshutdown.sh
│   │   │   │   ├── mdraid_start.sh
│   │   │   │   ├── mdraid-waitclean.sh
│   │   │   │   ├── md-shutdown.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-md.sh
│   │   │   ├── 90multipath
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── multipathd-needshutdown.sh
│   │   │   │   ├── multipathd.service
│   │   │   │   ├── multipathd.sh
│   │   │   │   ├── multipathd-stop.sh
│   │   │   │   └── multipath-shutdown.sh
│   │   │   ├── 90ppcmac
│   │   │   │   ├── load-thermal.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 90qemu
│   │   │   │   └── module-setup.sh
│   │   │   ├── 90qemu-net
│   │   │   │   └── module-setup.sh
│   │   │   ├── 90stratis
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── stratisd-init.service
│   │   │   │   ├── stratisd-start.sh
│   │   │   │   └── stratisd-stop.sh
│   │   │   ├── 91crypt-gpg
│   │   │   │   ├── crypt-gpg-lib.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── README
│   │   │   ├── 91crypt-loop
│   │   │   │   ├── crypt-loop-lib.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 91zipl
│   │   │   │   ├── install_zipl_cmdline.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-zipl.sh
│   │   │   ├── 95cifs
│   │   │   │   ├── cifs-lib.sh
│   │   │   │   ├── cifsroot.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-cifsroot.sh
│   │   │   ├── 95dasd
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-dasd.sh
│   │   │   ├── 95dasd_mod
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-dasd-mod.sh
│   │   │   ├── 95dasd_rules
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-dasd.sh
│   │   │   ├── 95dcssblk
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-dcssblk.sh
│   │   │   ├── 95debug
│   │   │   │   └── module-setup.sh
│   │   │   ├── 95fcoe
│   │   │   │   ├── cleanup-fcoe.sh
│   │   │   │   ├── fcoe-edd.sh
│   │   │   │   ├── fcoe-genrules.sh
│   │   │   │   ├── fcoe-up.sh
│   │   │   │   ├── lldpad.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── parse-fcoe.sh
│   │   │   │   └── stop-fcoe.sh
│   │   │   ├── 95fcoe-uefi
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-uefifcoe.sh
│   │   │   ├── 95fstab-sys
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── mount-sys.sh
│   │   │   ├── 95iscsi
│   │   │   │   ├── cleanup-iscsi.sh
│   │   │   │   ├── iscsiroot.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── mount-lun.sh
│   │   │   │   └── parse-iscsiroot.sh
│   │   │   ├── 95lunmask
│   │   │   │   ├── fc_transport_scan_lun.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── parse-lunmask.sh
│   │   │   │   └── sas_transport_scan_lun.sh
│   │   │   ├── 95nbd
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── nbd-generator.sh
│   │   │   │   ├── nbdroot.sh
│   │   │   │   └── parse-nbdroot.sh
│   │   │   ├── 95nfs
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── nfs-lib.sh
│   │   │   │   ├── nfsroot-cleanup.sh
│   │   │   │   ├── nfsroot.sh
│   │   │   │   ├── nfs-start-rpc.sh
│   │   │   │   └── parse-nfsroot.sh
│   │   │   ├── 95qeth_rules
│   │   │   │   └── module-setup.sh
│   │   │   ├── 95resume
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── parse-resume.sh
│   │   │   │   └── resume.sh
│   │   │   ├── 95rootfs-block
│   │   │   │   ├── block-genrules.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── mount-root.sh
│   │   │   │   ├── parse-block.sh
│   │   │   │   └── rootfallback.sh
│   │   │   ├── 95ssh-client
│   │   │   │   └── module-setup.sh
│   │   │   ├── 95terminfo
│   │   │   │   └── module-setup.sh
│   │   │   ├── 95udev-rules
│   │   │   │   ├── 59-persistent-storage.rules
│   │   │   │   ├── 61-persistent-storage.rules
│   │   │   │   ├── load-modules.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 95virtfs
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── mount-virtfs.sh
│   │   │   │   └── parse-virtfs.sh
│   │   │   ├── 95zfcp
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-zfcp.sh
│   │   │   ├── 95zfcp_rules
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-zfcp.sh
│   │   │   ├── 95znet
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-ccw.sh
│   │   │   ├── 96securityfs
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── securityfs.sh
│   │   │   ├── 97biosdevname
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── parse-biosdevname.sh
│   │   │   ├── 97masterkey
│   │   │   │   ├── masterkey.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── README
│   │   │   ├── 98dracut-systemd
│   │   │   │   ├── dracut-cmdline-ask.service
│   │   │   │   ├── dracut-cmdline-ask.sh
│   │   │   │   ├── dracut-cmdline.service
│   │   │   │   ├── dracut-cmdline.service.8
│   │   │   │   ├── dracut-cmdline.service.8.asc
│   │   │   │   ├── dracut-cmdline.sh
│   │   │   │   ├── dracut-emergency.service
│   │   │   │   ├── dracut-emergency.sh
│   │   │   │   ├── dracut-initqueue.service
│   │   │   │   ├── dracut-initqueue.service.8
│   │   │   │   ├── dracut-initqueue.service.8.asc
│   │   │   │   ├── dracut-initqueue.sh
│   │   │   │   ├── dracut-mount.service
│   │   │   │   ├── dracut-mount.service.8
│   │   │   │   ├── dracut-mount.service.8.asc
│   │   │   │   ├── dracut-mount.sh
│   │   │   │   ├── dracut-pre-mount.service
│   │   │   │   ├── dracut-pre-mount.service.8
│   │   │   │   ├── dracut-pre-mount.service.8.asc
│   │   │   │   ├── dracut-pre-mount.sh
│   │   │   │   ├── dracut-pre-pivot.service
│   │   │   │   ├── dracut-pre-pivot.service.8
│   │   │   │   ├── dracut-pre-pivot.service.8.asc
│   │   │   │   ├── dracut-pre-pivot.sh
│   │   │   │   ├── dracut-pre-trigger.service
│   │   │   │   ├── dracut-pre-trigger.service.8
│   │   │   │   ├── dracut-pre-trigger.service.8.asc
│   │   │   │   ├── dracut-pre-trigger.sh
│   │   │   │   ├── dracut-pre-udev.service
│   │   │   │   ├── dracut-pre-udev.service.8
│   │   │   │   ├── dracut-pre-udev.service.8.asc
│   │   │   │   ├── dracut-pre-udev.sh
│   │   │   │   ├── dracut-shutdown.service
│   │   │   │   ├── dracut-shutdown.service.8
│   │   │   │   ├── dracut-shutdown.service.8.asc
│   │   │   │   ├── dracut-tmpfiles.conf
│   │   │   │   ├── emergency.service
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── rootfs-generator.sh
│   │   │   ├── 98ecryptfs
│   │   │   │   ├── ecryptfs-mount.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── README
│   │   │   ├── 98integrity
│   │   │   │   ├── evm-enable.sh
│   │   │   │   ├── ima-keys-load.sh
│   │   │   │   ├── ima-policy-load.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── README
│   │   │   ├── 98pollcdrom
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── pollcdrom.sh
│   │   │   ├── 98selinux
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── selinux-loadpolicy.sh
│   │   │   ├── 98syslog
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── parse-syslog-opts.sh
│   │   │   │   ├── README
│   │   │   │   ├── rsyslog.conf
│   │   │   │   ├── rsyslogd-start.sh
│   │   │   │   ├── rsyslogd-stop.sh
│   │   │   │   └── syslog-cleanup.sh
│   │   │   ├── 98usrmount
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── mount-usr.sh
│   │   │   ├── 99base
│   │   │   │   ├── dracut-lib.sh
│   │   │   │   ├── initqueue.sh
│   │   │   │   ├── init.sh
│   │   │   │   ├── loginit.sh
│   │   │   │   ├── memtrace-ko.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── parse-root-opts.sh
│   │   │   │   └── rdsosreport.sh
│   │   │   ├── 99fs-lib
│   │   │   │   ├── fs-lib.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 99img-lib
│   │   │   │   ├── img-lib.sh
│   │   │   │   └── module-setup.sh
│   │   │   ├── 99shutdown
│   │   │   │   ├── module-setup.sh
│   │   │   │   └── shutdown.sh
│   │   │   ├── 99squash
│   │   │   │   ├── clear-squash.sh
│   │   │   │   ├── init.sh
│   │   │   │   ├── module-setup.sh
│   │   │   │   ├── setup-squash.sh
│   │   │   │   └── squash-mnt-clear.service
│   │   │   └── 99uefi-lib
│   │   │       ├── module-setup.sh
│   │   │       └── uefi-lib.sh
│   │   └── skipcpio
│   └── kernel
│       └── install.d
│           ├── 50-dracut.install
│           └── 51-dracut-rescue.install
└── share
    ├── bash-completion
    │   └── completions
    │       ├── dracut
    │       └── lsinitrd
    ├── man
    │   ├── man1
    │   │   └── lsinitrd.1.gz
    │   ├── man5
    │   │   └── dracut.conf.5.gz
    │   ├── man7
    │   │   ├── dracut.bootup.7.gz
    │   │   ├── dracut.cmdline.7.gz
    │   │   ├── dracut.kernel.7.gz -> /nix/store/qlz09sdvygby5jvvvs54wsvkcimp015l-dracut/share/man/man7/dracut.cmdline.7.gz
    │   │   └── dracut.modules.7.gz
    │   └── man8
    │       ├── dracut.8.gz
    │       ├── dracut-catimages.8.gz
    │       ├── dracut-cmdline.service.8.gz
    │       ├── dracut-initqueue.service.8.gz
    │       ├── dracut-mount.service.8.gz
    │       ├── dracut-pre-mount.service.8.gz
    │       ├── dracut-pre-pivot.service.8.gz
    │       ├── dracut-pre-trigger.service.8.gz
    │       ├── dracut-pre-udev.service.8.gz
    │       ├── dracut-shutdown.service.8.gz
    │       ├── mkinitrd.8.gz
    │       └── mkinitrd-suse.8.gz
    └── pkgconfig
        └── dracut.pc

105 directories, 353 files
```
