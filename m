From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [18.03] Security backport for fuse (CVE-2018-10906)
Date: Sun, 21 Oct 2018 09:04:34 +0000
Message-ID: <48757.c431651582@nixpkgs.nixlore.dev>
In-Reply-To: <48757@nixpkgs.nixlore.dev>
References: <48757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48757#issuecomment-431651582
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, unfortunately this seems to break `xen`:
```
  CC    i386-dm/pci-hotplug.o
  CC    i386-dm/piix4acpi.o
  CC    i386-dm/xenstore.o
  CC    i386-dm/xen_platform.o
  CC    i386-dm/xen_machine_fv.o
  CC    i386-dm/xen_machine_pv.o
  CC    i386-dm/xen_backend.o
  CC    i386-dm/xenfb.o
  CC    i386-dm/xen_console.o
  CC    i386-dm/xen_disk.o
  CC    i386-dm/exec-dm.o
  CC    i386-dm/pci_emulation.o
  CC    i386-dm/helper2.o
  CC    i386-dm/battery_mgmt.o
  CC    i386-dm/tpm_tis.o
  CC    i386-dm/pass-through.o
  CC    i386-dm/pt-msi.o
  CC    i386-dm/pt-graphics.o
  CC    i386-dm/kqemu.o
  CC    i386-dm/i386-dis.o
  AR    i386-dm/libqemu.a
  LINK  i386-dm/qemu-dm
collect2: error: ld returned 1 exit status
make[4]: *** [Makefile:740: qemu-dm] Error 1
make[4]: Leaving directory '/build/xen-4.8.2/tools/qemu-xen-traditional-dir/i386-dm'
make[3]: *** [Makefile:42: subdir-i386-dm] Error 2
make[3]: Leaving directory '/build/xen-4.8.2/tools/qemu-xen-traditional-dir'
make[2]: *** [Makefile:199: subdir-all-qemu-xen-traditional-dir] Error 2
make[2]: Leaving directory '/build/xen-4.8.2/tools'
make[1]: *** [/build/xen-4.8.2/tools/../tools/Rules.mk:212: subdirs-install] Error 2
make[1]: Leaving directory '/build/xen-4.8.2/tools'
make: *** [Makefile:101: install-tools] Error 2
builder for '/nix/store/dknj9bhk9cl53wwaxqhxnlrng0vqz1fk-xen-4.8.2.drv' failed with exit code 2
note: build failure may have been caused by lack of free disk space
error: build of '/nix/store/dknj9bhk9cl53wwaxqhxnlrng0vqz1fk-xen-4.8.2.drv' failed
```
