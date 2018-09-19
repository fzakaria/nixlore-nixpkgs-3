From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iasl: 20180313 -> 20180629
Date: Wed, 19 Sep 2018 09:58:16 +0000
Message-ID: <46272.c422736725@nixpkgs.nixlore.dev>
In-Reply-To: <46272@nixpkgs.nixlore.dev>
References: <46272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46272#issuecomment-422736725
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error build xen with iasl 20180629

```
sh ./mkhex rombios ../rombios/BIOS-bochs-latest >> roms.inc.new
gcc   -m32 -march=i686 -DBUILD_ID -fno-strict-aliasing -std=gnu99 -Wall -Wstrict-prototypes -Wdeclaration-after-statement -Wno-unused-but-set-variable -Wno-$
echo "#endif" >> roms.inc.new
gcc   -m32 -march=i686 -DBUILD_ID -fno-strict-aliasing -std=gnu99 -Wall -Wstrict-prototypes -Wdeclaration-after-statement -Wno-unused-but-set-variable -Wno-$
echo "#ifdef ROM_INCLUDE_VGABIOS" >> roms.inc.new
gcc   -m32 -march=i686 -DBUILD_ID -fno-strict-aliasing -std=gnu99 -Wall -Wstrict-prototypes -Wdeclaration-after-statement -Wno-unused-but-set-variable -Wno-$
dsdt_15cpu.c:4453:27: error: 'dsdt_15cpu' undeclared here (not in a function); did you mean 'dsdt_15cpu_len'?
 int dsdt_15cpu_len=sizeof(dsdt_15cpu);
                           ^~~~~~~~~~
                           dsdt_15cpu_len
dsdt_anycpu.c:7495:28: error: 'dsdt_anycpu' undeclared here (not in a function); did you mean 'dsdt_anycpu_len'?
 int dsdt_anycpu_len=sizeof(dsdt_anycpu);
                            ^~~~~~~~~~~
                            dsdt_anycpu_len
make[7]: *** [/build/xen-4.8.3/tools/firmware/hvmloader/../../../tools/Rules.mk:193: dsdt_15cpu.o] Error 1
make[7]: *** Waiting for unfinished jobs....
sh ./mkhex vgabios_stdvga ../vgabios/VGABIOS-lgpl-latest.bin >> roms.inc.new
make[7]: *** [/build/xen-4.8.3/tools/firmware/hvmloader/../../../tools/Rules.mk:193: dsdt_anycpu.o] Error 1
echo "#endif" >> roms.inc.new
echo "#ifdef ROM_INCLUDE_VGABIOS" >> roms.inc.new
sh ./mkhex vgabios_cirrusvga ../vgabios/VGABIOS-lgpl-latest.cirrus.bin >> roms.inc.new
dsdt_anycpu_qemu_xen.c:4619:37: error: 'dsdt_anycpu_qemu_xen' undeclared here (not in a function); did you mean 'dsdt_anycpu_qemu_xen_len'?
 int dsdt_anycpu_qemu_xen_len=sizeof(dsdt_anycpu_qemu_xen);
                                     ^~~~~~~~~~~~~~~~~~~~
                                     dsdt_anycpu_qemu_xen_len
make[7]: *** [/build/xen-4.8.3/tools/firmware/hvmloader/../../../tools/Rules.mk:193: dsdt_anycpu_qemu_xen.o] Error 1
echo "#endif" >> roms.inc.new
echo "#ifdef ROM_INCLUDE_ETHERBOOT" >> roms.inc.new
sh ./mkhex etherboot ../etherboot/ipxe/src/bin/rtl8139.rom ../etherboot/ipxe/src/bin/8086100e.rom >> roms.inc.new
../../libacpi/build.c: In function 'construct_secondary_tables':
../../libacpi/build.c:383:49: error: 'ssdt_pm' undeclared (first use in this function); did you mean 'ssdt'?
         ssdt = ctxt->mem_ops.alloc(ctxt, sizeof(ssdt_pm), 16);
                                                 ^~~~~~~
                                                 ssdt
../../libacpi/build.c:383:49: note: each undeclared identifier is reported only once for each function it appears in
../../libacpi/build.c:391:49: error: 'ssdt_s3' undeclared (first use in this function); did you mean 'ssdt_pm'?
         ssdt = ctxt->mem_ops.alloc(ctxt, sizeof(ssdt_s3), 16);
                                                 ^~~~~~~
                                                 ssdt_pm
../../libacpi/build.c:401:49: error: 'ssdt_s4' undeclared (first use in this function); did you mean 'ssdt_s3'?
         ssdt = ctxt->mem_ops.alloc(ctxt, sizeof(ssdt_s4), 16);
                                                 ^~~~~~~
                                                 ssdt_s3
../../libacpi/build.c:415:49: error: 'ssdt_tpm' undeclared (first use in this function); did you mean 'ssdt_pm'?
         ssdt = ctxt->mem_ops.alloc(ctxt, sizeof(ssdt_tpm), 16);
                                                 ^~~~~~~~
                                                 ssdt_pm
make[7]: *** [/build/xen-4.8.3/tools/firmware/hvmloader/../../../tools/Rules.mk:193: build.o] Error 1
echo "#endif" >> roms.inc.new
mv roms.inc.new roms.inc
make[7]: Leaving directory '/build/xen-4.8.3/tools/firmware/hvmloader'
make[6]: *** [Makefile:68: all] Error 2
make[6]: Leaving directory '/build/xen-4.8.3/tools/firmware/hvmloader'
make[5]: *** [/build/xen-4.8.3/tools/firmware/../../tools/Rules.mk:217: subdir-all-hvmloader] Error 2
make[5]: Leaving directory '/build/xen-4.8.3/tools/firmware'
make[4]: *** [/build/xen-4.8.3/tools/firmware/../../tools/Rules.mk:212: subdirs-all] Error 2
make[4]: Leaving directory '/build/xen-4.8.3/tools/firmware'
make[3]: *** [Makefile:30: all] Error 2
make[3]: Leaving directory '/build/xen-4.8.3/tools/firmware'
make[2]: *** [/build/xen-4.8.3/tools/../tools/Rules.mk:217: subdir-install-firmware] Error 2
make[2]: Leaving directory '/build/xen-4.8.3/tools'
make[1]: *** [/build/xen-4.8.3/tools/../tools/Rules.mk:212: subdirs-install] Error 2
make[1]: Leaving directory '/build/xen-4.8.3/tools'
make: *** [Makefile:101: install-tools] Error 2

```
