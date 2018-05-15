From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe can't load module: modules.dep missing on linuxManualConfig
Date: Tue, 15 May 2018 02:23:07 +0000
Message-ID: <40485.c389022033@nixpkgs.nixlore.dev>
In-Reply-To: <40485@nixpkgs.nixlore.dev>
References: <40485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40485#issuecomment-389022033
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's worth mentioning but it's a kernel built through an overlya via
```
super.linuxManualConfig {
   inherit (super) stdenv hostPlatform;

    inherit (super.linux_mptcp) version;

    modDirVersion="4.9.87";

    # or config.tpl
    configfile = /home/teto/mptcp/config_off;

    src= filter-src /home/teto/mptcp;
    allowImportFromDerivation = true;
  };
```

and then deployed via nixops. Even with `CONFIG_MODULE_COMPRESS=n`, modprobe tcp_probe won't start. strace gives:
```
1055  openat(AT_FDCWD, "/run/current-system/kernel-modules/lib/modules/4.9.87/modules.dep.bin", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1055  openat(AT_FDCWD, "/run/current-system/kernel-modules/lib/modules/4.9.87/modules.dep.bin", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1055  openat(AT_FDCWD, "/run/current-system/kernel-modules/lib/modules/4.9.87/modules.alias.bin", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
and indeed the file modules.dep doesn't exist while it seems mandatory (?!):
```

ls -R /run/current-system/kernel-modules/lib
/run/current-system/kernel-modules/lib:
firmware  modules

/run/current-system/kernel-modules/lib/firmware:

/run/current-system/kernel-modules/lib/modules:
4.9.87

/run/current-system/kernel-modules/lib/modules/4.9.87:
kernel  modules.builtin  modules.order

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel:
crypto  drivers  fs  lib  mm  net

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/crypto:
crc32_generic.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/drivers:
block  net  thermal  xen

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/drivers/block:
zram

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/drivers/block/zram:
zram.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/drivers/net:
bonding

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/drivers/net/bonding:
bonding.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/drivers/thermal:
x86_pkg_temp_thermal.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/drivers/xen:
tmem.ko  xen-acpi-processor.ko  xen-gntalloc.ko  xen-gntdev.ko  xen-pciback

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/drivers/xen/xen-pciback:
xen-pciback.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/fs:
efivarfs  f2fs  nfs  nls  udf

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/fs/efivarfs:
efivarfs.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/fs/f2fs:
f2fs.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/fs/nfs:
flexfilelayout

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/fs/nfs/flexfilelayout:
nfs_layout_flexfiles.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/fs/nls:
nls_cp437.ko  nls_iso8859-1.ko  nls_utf8.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/fs/udf:
udf.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/lib:
crc-itu-t.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/mm:
zsmalloc.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/net:
ipv4  ipv6  mptcp  netfilter  sched

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/net/ipv4:
netfilter  tcp_probe.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/net/ipv4/netfilter:
iptable_nat.ko  ipt_MASQUERADE.ko  nf_log_arp.ko  nf_log_ipv4.ko  nf_nat_ipv4.ko  nf_nat_masquerade_ipv4.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/net/ipv6:
netfilter

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/net/ipv6/netfilter:
nf_log_ipv6.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/net/mptcp:
mptcp_balia.ko  mptcp_coupled.ko  mptcp_olia.ko  mptcp_redundant.ko  mptcp_rr.ko  mptcp_wvegas.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/net/netfilter:
nf_log_common.ko  nf_nat_irc.ko  nf_nat_redirect.ko  xt_addrtype.ko  xt_mark.ko  xt_REDIRECT.ko
nf_nat_ftp.ko     nf_nat.ko      nf_nat_sip.ko       xt_LOG.ko       xt_nat.ko

/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/net/sched:
act_bpf.ko  cls_bpf.ko

```
