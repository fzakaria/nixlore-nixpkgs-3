From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: enable structuredAttrs
Date: Sun, 27 Dec 2026 23:57:33 +0000
Message-ID: <607807.rc5069173068@nixpkgs.nixlore.dev>
In-Reply-To: <607807.rc5068920463@nixpkgs.nixlore.dev>
References: <607807@nixpkgs.nixlore.dev> <607807.rc5068920463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607807#discussion_r5069173068
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227235733.qn8jjVmQILcohcOMLNq1RR-7t-rFErOUnYp5GkHXKxs@z>

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix

Diffoscope result: no change at all for `$ocaml`, only store path changes for `$man`, `$doc`, and `$dev`.

For `$boot`:
```
--- before-boot/
+++ after-boot/
│   --- before-boot/boot
├── +++ after-boot/boot
│ │   --- before-boot/boot/xen-4.22.1
│ ├── +++ after-boot/boot/xen-4.22.1
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,4 +1,4 @@
│ │ │  
│ │ │  Displaying notes found in: .note
│ │ │    Owner                Data size 	Description
│ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: 739df5ba0a19e5ba448d1c30f423c5ce72809dc9
│ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: 71836bec6304edaa003fcae84d6aeeebe1fbf789
│ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ @@ -740393,24 +740393,25 @@
│ │ │  	adc    $0x0,%al
│ │ │  	add    %al,(%eax)
│ │ │  	add    (%eax),%eax
│ │ │  	add    %al,(%eax)
│ │ │  	inc    %edi
│ │ │  	dec    %esi
│ │ │  	push   %ebp
│ │ │ +	add    %dh,-0x63(%ebx)
│ │ │ +	cmc
│ │ │ +	mov    $0xbae5190a,%edx
│ │ │ +	inc    %esp
│ │ │ +	lea    (%eax,%esi,1),%ebx
│ │ │ +	hlt
│ │ │ +	and    %ebp,%eax
│ │ │ +	into
│ │ │ +	jb     0x3f27ea
│ │ │ +	popf
│ │ │ +	leave
│ │ │ -	add    %dh,-0x7d(%ecx)
│ │ │ -	imul   $0x63,%esp,%ebp
│ │ │ -	add    $0xed,%al
│ │ │ -	stos   %al,%es:(%edi)
│ │ │ -	add    %bh,(%edi)
│ │ │ -	lret   $0x4de8
│ │ │ -	push   $0xffffffee
│ │ │ -	jmp    0x3f284a
│ │ │ -	sti
│ │ │ -	testl  $0x0,0x0(%ecx)
│ │ │  	...
│ │ │  	endbr64
│ │ │  	push   %ebx
│ │ │  	dec    %eax
│ │ │  	lea    0xfffdd007,%esi
│ │ │  	dec    %eax
│ │ │  	mov    %edi,%ebx
│ │   --- before-boot/boot/xen-4.22.1.efi
│ ├── +++ after-boot/boot/xen-4.22.1.efi
│ │ ├── objdump
│ │ │ @@ -26,15 +26,15 @@
│ │ │  MajorImageVersion	4
│ │ │  MinorImageVersion	22
│ │ │  MajorSubsystemVersion	2
│ │ │  MinorSubsystemVersion	0
│ │ │  Win32Version		00000000
│ │ │  SizeOfImage		00a00000
│ │ │  SizeOfHeaders		000002e0
│ │ │ +CheckSum		0032f58f
│ │ │ -CheckSum		00333292
│ │ │  Subsystem		0000000a	(EFI application)
│ │ │  DllCharacteristics	00000140
│ │ │  					DYNAMIC_BASE
│ │ │  					NX_COMPAT
│ │ │  SizeOfStackReserve	0000000000000000
│ │ │  SizeOfStackCommit	0000000000000000
│ │ │  SizeOfHeapReserve	0000000000000000
│ │ │ @@ -2527,15 +2527,15 @@
│ │ │  	reloc   94 offset  f08 [825f08] DIR64
│ │ │  	reloc   95 offset  f28 [825f28] DIR64
│ │ │  
│ │ │  There is a debug directory in .buildid at 0xffff82d040462780
│ │ │  
│ │ │  Type                Size     Rva      Offset
│ │ │    2        CodeView 00000019 0046279c 001f265c
│ │ │ +(format RSDS signature 5c250f22031d1bb48b77bf42944f352c age 1 pdb (none))
│ │ │ -(format RSDS signature db794c949a94a3d3b0091842f940f809 age 1 pdb (none))
│ │ │  
│ │ │  Sections:
│ │ │  Idx Name          Size      VMA               LMA               File off  Algn
│ │ │    0 .text         0018fbc4  ffff82d040200000  ffff82d040200000  000002e0  2**4
│ │ │                    CONTENTS, ALLOC, LOAD, READONLY, CODE
│ │ │    1 .rodata       00062778  ffff82d040400000  ffff82d040400000  0018fec0  2**2
│ │ │                    CONTENTS, ALLOC, LOAD, DATA
│ │ │ @@ -592886,23 +592886,18 @@
│ │ │  ffff82d040462790:	sbb    %eax,(%rax)
│ │ │  ffff82d040462792:	add    %al,(%rax)
│ │ │  ffff82d040462794:	pushf
│ │ │  ffff82d040462795:	(bad)
│ │ │  ffff82d040462796:	add    %r11b,0x1f(%rsi,%r12,1)
│ │ │  ffff82d04046279b:	add    %dl,0x53(%rdx)
│ │ │  ffff82d04046279e:	rex.R push %rbx
│ │ │ +ffff82d0404627a0:	and    (%rdi),%cl
│ │ │ +ffff82d0404627a2:	and    $0xb4031d5c,%eax
│ │ │ +ffff82d0404627a7:	sbb    -0x6bbd4089(%rbx),%ecx
│ │ │ +ffff82d0404627ad:	rex.WRXB xor $0x12c,%rax
│ │ │ -ffff82d0404627a0:	xchg   %eax,%esp
│ │ │ -ffff82d0404627a1:	rex.WR jns ffff82d04046277f <hpet_msi_type+0x47>
│ │ │ -ffff82d0404627a4:	xchg   %eax,%esp
│ │ │ -ffff82d0404627a5:	(bad)
│ │ │ -ffff82d0404627a6:	shll   %cl,0x421809b0(%rbx)
│ │ │ -ffff82d0404627ac:	stc
│ │ │ -ffff82d0404627ad:	rex clc
│ │ │ -ffff82d0404627af:	or     %eax,(%rcx)
│ │ │ -ffff82d0404627b1:	add    %al,(%rax)
│ │ │  	...
│ │ │  
│ │ │  Disassembly of section .init:
│ │ │  
│ │ │  ffff82d040600000 <__2M_init_start>:
│ │ │  ffff82d040600000:	endbr64
│ │ │  ffff82d040600004:	push   %rbx
│ │   --- before-boot/boot/xen-4.22.1.gz
│ ├── +++ after-boot/boot/xen-4.22.1.gz
│ │ ├── xen-4.22.1
│ │ │ ├── readelf --wide --notes {}
│ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │  
│ │ │ │  Displaying notes found in: .note
│ │ │ │    Owner                Data size 	Description
│ │ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: 739df5ba0a19e5ba448d1c30f423c5ce72809dc9
│ │ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: 71836bec6304edaa003fcae84d6aeeebe1fbf789
│ │ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ │ @@ -740393,24 +740393,25 @@
│ │ │ │  	adc    $0x0,%al
│ │ │ │  	add    %al,(%eax)
│ │ │ │  	add    (%eax),%eax
│ │ │ │  	add    %al,(%eax)
│ │ │ │  	inc    %edi
│ │ │ │  	dec    %esi
│ │ │ │  	push   %ebp
│ │ │ │ +	add    %dh,-0x63(%ebx)
│ │ │ │ +	cmc
│ │ │ │ +	mov    $0xbae5190a,%edx
│ │ │ │ +	inc    %esp
│ │ │ │ +	lea    (%eax,%esi,1),%ebx
│ │ │ │ +	hlt
│ │ │ │ +	and    %ebp,%eax
│ │ │ │ +	into
│ │ │ │ +	jb     0x3f27ea
│ │ │ │ +	popf
│ │ │ │ +	leave
│ │ │ │ -	add    %dh,-0x7d(%ecx)
│ │ │ │ -	imul   $0x63,%esp,%ebp
│ │ │ │ -	add    $0xed,%al
│ │ │ │ -	stos   %al,%es:(%edi)
│ │ │ │ -	add    %bh,(%edi)
│ │ │ │ -	lret   $0x4de8
│ │ │ │ -	push   $0xffffffee
│ │ │ │ -	jmp    0x3f284a
│ │ │ │ -	sti
│ │ │ │ -	testl  $0x0,0x0(%ecx)
│ │ │ │  	...
│ │ │ │  	endbr64
│ │ │ │  	push   %ebx
│ │ │ │  	dec    %eax
│ │ │ │  	lea    0xfffdd007,%esi
│ │ │ │  	dec    %eax
│ │ │ │  	mov    %edi,%ebx
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 1286501   	Blocks: 2577       IO Block: 131072 regular file
│ │ │ -  Size: 1286502   	Blocks: 2577       IO Block: 131072 regular file
│ │ │  Device: 0,33	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
For `$out`: store path changes plus:
```
 │   --- before/bin/oxenstored
│ ├── +++ after/bin/oxenstored
│ │ ├── readelf --wide --dynamic {}
│ │ │ @@ -3,15 +3,15 @@
│ │ │    Tag        Type                         Name/Value
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libxenctrl.so.4.22]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libxenguest.so.4.22]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libxenevtchn.so.1]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
│ │ │ + 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/29bh2l5v3mvxpa4npp5wn83pzih172z0-xen-4.22.1/lib]
│ │ │ - 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/jbywc3h2kirq2bd9di8mkvdrs5p2dv1q-xen-4.22.1/lib]
│ │ │   0x000000000000000c (INIT)               0xc9000
│ │ │   0x000000000000000d (FINI)               0x1bb208
│ │ │   0x0000000000000019 (INIT_ARRAY)         0x1fe090
│ │ │   0x000000000000001b (INIT_ARRAYSZ)       8 (bytes)
│ │ │   0x000000000000001a (FINI_ARRAY)         0x1fe098
│ │ │   0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
│ │ │   0x0000000000000004 (HASH)               0x3a8
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -6254,15 +6254,15 @@
│ │ │  GLIBC_2.32
│ │ │  GLIBC_2.16
│ │ │  GLIBC_2.3
│ │ │  GLIBC_2.3.2
│ │ │  GLIBC_2.34
│ │ │  GLIBC_2.9
│ │ │  libxenguest_4.22.0
│ │ │ +/nix/store/29bh2l5v3mvxpa4npp5wn83pzih172z0-xen-4.22.1/lib
│ │ │ -/nix/store/jbywc3h2kirq2bd9di8mkvdrs5p2dv1q-xen-4.22.1/lib
│ │ │  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
│ │ │  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
│ │ │  $$M;>vSI
│ │ │  4$M;>vUH
│ │ │  d$8M;>vDM
│ │ │  L$(M;>vGI
│ │ │  L$0M;>v:M
│ │ │ @@ -8346,15 +8346,15 @@
│ │ │  Define.maxwatch
│ │ │  Define.maxrequests
│ │ │  Define.maxtransaction
│ │ │  Define.conflict_rate_limit_is_aggregate
│ │ │  Define.maxwatchevents
│ │ │  Define.conflict_burst_limit
│ │ │  Define.gc_max_overhead
│ │ │ +/nix/store/29bh2l5v3mvxpa4npp5wn83pzih172z0-xen-4.22.1/libexec/xen
│ │ │ -/nix/store/jbywc3h2kirq2bd9di8mkvdrs5p2dv1q-xen-4.22.1/libexec/xen
│ │ │  /var/run/xenstored
│ │ │  /var/run/xen
│ │ │  /etc/xen
│ │ │  /var/log/xen
│ │ │  No plugin loaded
│ │ │  plugin_interface_v1.ml
│ │ │  Plugin_interface_v1.register_plugin_v1
│ │ ├── readelf --wide --decompress --hex-dump=.dynstr {}
│ │ │ @@ -10489,17 +10489,17 @@
│ │ │    0x00064188 435f322e 332e3400 474c4942 435f322e C_2.3.4.GLIBC_2.
│ │ │    0x00064198 31370047 4c494243 5f322e33 3200474c 17.GLIBC_2.32.GL
│ │ │    0x000641a8 4942435f 322e3136 00474c49 42435f32 IBC_2.16.GLIBC_2
│ │ │    0x000641b8 2e330047 4c494243 5f322e33 2e320047 .3.GLIBC_2.3.2.G
│ │ │    0x000641c8 4c494243 5f322e33 3400474c 4942435f LIBC_2.34.GLIBC_
│ │ │    0x000641d8 322e3900 6c696278 656e6775 6573745f 2.9.libxenguest_
│ │ │    0x000641e8 342e3232 2e30002f 6e69782f 73746f72 4.22.0./nix/stor
│ │ │ +  0x000641f8 652f3239 6268326c 3576336d 76787061 e/29bh2l5v3mvxpa
│ │ │ +  0x00064208 346e7070 35776e38 33707a69 68313732 4npp5wn83pzih172
│ │ │ +  0x00064218 7a302d78 656e2d34 2e32322e 312f6c69 z0-xen-4.22.1/li
│ │ │ -  0x000641f8 652f6a62 79776333 68326b69 72713262 e/jbywc3h2kirq2b
│ │ │ -  0x00064208 64396469 386d6b76 64727335 70326476 d9di8mkvdrs5p2dv
│ │ │ -  0x00064218 31712d78 656e2d34 2e32322e 312f6c69 1q-xen-4.22.1/li
│ │ │    0x00064228 62005858 58585858 58585858 58585858 b.XXXXXXXXXXXXXX
│ │ │    0x00064238 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
│ │ │    0x00064248 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
│ │ │    0x00064258 58585858 58585858 58585858 58585800 XXXXXXXXXXXXXXX.
│ │ │    0x00064268 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
│ │ │    0x00064278 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
│ │ │    0x00064288 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
│ │ ├── readelf --wide --decompress --hex-dump=.data {}
│ │ │ @@ -322,88 +322,88 @@
│ │ │    0x002003f0 61636b65 74a02e58 656e6275 732e5873 acket..Xenbus.Xs
│ │ │    0x00200400 5f72696e 67a02958 656e6275 732e5862 _ring.)Xenbus.Xb
│ │ │    0x00200410 a0041040 a0c03350 6c756769 6e5f696e ...@..3Plugin_in
│ │ │    0x00200420 74657266 6163655f 76319030 bbe2144e terface_v1.0...N
│ │ │    0x00200430 6df9f433 b2c4fb0a 71cd279b 903013d0 m..3....q.'..0..
│ │ │    0x00200440 df923e8c 7ffb0247 d5ad8fc3 e446a004 ..>....G.....F..
│ │ │    0x00200450 0640a0c0 25506174 68739030 3e720ec4 .@..%Paths.0>r..
│ │ │ +  0x00200460 fb0ca5d6 01d67b9a e7e37410 9030c7c4 ......{...t..0..
│ │ │ +  0x00200470 9bdc627d 429ca7ba 0369136f 671fa004 ..b}B....i.og...
│ │ │ -  0x00200460 fb0ca5d6 01d67b9a e7e37410 9030e2d7 ......{...t..0..
│ │ │ -  0x00200470 de54667a 37c94fb2 5a03b644 fd83a004 .Tfz7.O.Z..D....
│ │ │    0x00200480 0640a0c0 26446566 696e6590 306c4bde .@..&Define.0lK.
│ │ │ +  0x00200490 42ba8263 39906950 a3e67c43 5b903066 B..c9.iP..|C[.0f
│ │ │ +  0x002004a0 9690274d 31fb7241 9d0c6b69 1248a4a0 ..'M1.rA..ki.H..
│ │ │ -  0x00200490 42ba8263 39906950 a3e67c43 5b9030d0 B..c9.iP..|C[.0.
│ │ │ -  0x002004a0 bd28c874 640bd717 d3694c7b 68309ba0 .(.td....iL{h0..
│ │ │    0x002004b0 040640a0 c0265374 64657874 90300c64 ..@..&Stdext.0.d
│ │ │    0x002004c0 97a036ff 82d5a34c a308786d a2a69030 ..6....L..xm...0
│ │ │    0x002004d0 a8742c45 7ba80d3a 5fb69c3e 9e9d008a .t,E{..:_..>....
│ │ │    0x002004e0 a0040640 a0c02454 72696590 30630d49 ...@..$Trie.0c.I
│ │ │    0x002004f0 5878564c dd0a208c 263a5e1b 8d903041 XxVL.. .&:^...0A
│ │ │    0x00200500 d5e447d2 60c0d39e 5ef608b2 794691a0 ..G.`...^...yF..
│ │ │    0x00200510 040640a0 c026436f 6e666967 90301131 ..@..&Config.0.1
│ │ │    0x00200520 f653eed5 cdc5ffe8 d1292321 1d2b9030 .S.......)#!.+.0
│ │ │    0x00200530 e45565b6 21923345 b00a5bf5 b3b97dbe .Ue.!.3E..[...}.
│ │ │    0x00200540 a0040640 a0c02650 61636b65 74903038 ...@..&Packet.08
│ │ │    0x00200550 a36b56fb 77719467 27b7be08 c0b6e690 .kV.wq.g'.......
│ │ │    0x00200560 30ba6b1c 80844156 73f7a6b6 28c565bc 0.k...AVs...(.e.
│ │ │    0x00200570 59a00406 40a0c027 4c6f6767 696e6790 Y...@..'Logging.
│ │ │    0x00200580 301a97ac 557f484d 4d8808a0 24caba62 0...U.HMM...$..b
│ │ │ +  0x00200590 cd903029 2273df2b 771263a2 dab4ef3b ..0)"s.+w.c....;
│ │ │ +  0x002005a0 b11d37a0 040640a0 c0255175 6f746190 ..7...@..%Quota.
│ │ │ -  0x00200590 cd903089 0693d07e 54a67522 935f8327 ..0....~T.u"._.'
│ │ │ -  0x002005a0 c3e02ba0 040640a0 c0255175 6f746190 ..+...@..%Quota.
│ │ │    0x002005b0 30cefefd 01c8b4df b1d5cdab 2d36797b 0...........-6y{
│ │ │ +  0x002005c0 ed9030c9 0f44d7d1 93a991ff 9453ee28 ..0..D.......S.(
│ │ │ +  0x002005d0 abb447a0 040640a0 c0265379 6d626f6c ..G...@..&Symbol
│ │ │ -  0x002005c0 ed903006 599a5ef5 ba2e2c71 e02b531e ..0.Y.^...,q.+S.
│ │ │ -  0x002005d0 02c873a0 040640a0 c0265379 6d626f6c ..s...@..&Symbol
│ │ │    0x002005e0 90308c94 90c555b1 8af56c16 08727167 .0....U...l..rqg
│ │ │    0x002005f0 0cef9030 929f12b3 6caf6092 0e1da11c ...0....l.`.....
│ │ │    0x00200600 7c6d25a9 a0040640 a0c02555 74696c73 |m%....@..%Utils
│ │ │    0x00200610 9030bca5 f17a0126 29b20073 5d60a6b4 .0...z.&)..s]`..
│ │ │ +  0x00200620 e40e9030 767e3ce4 8f7b1b90 f672385d ...0v~<..{...r8]
│ │ │ +  0x00200630 6d937e1c a0040640 a0c02545 76656e74 m.~....@..%Event
│ │ │ -  0x00200620 e40e9030 ffac1fcc 6ff66f50 70c11342 ...0....o.oPp..B
│ │ │ -  0x00200630 a622284d a0040640 a0c02545 76656e74 ."(M...@..%Event
│ │ │    0x00200640 90302360 5e1ca764 6d989756 22610608 .0#`^..dm..V"a..
│ │ │ +  0x00200650 2ca39030 3c3413e1 4614df51 d9bafc21 ,..0<4..F..Q...!
│ │ │ +  0x00200660 9c21dd81 a0040640 a0c02644 6f6d6169 .!.....@..&Domai
│ │ │ -  0x00200650 2ca39030 b7d9536f 4b39ed13 f22cd116 ,..0..SoK9...,..
│ │ │ -  0x00200660 1a2f464f a0040640 a0c02644 6f6d6169 ./FO...@..&Domai
│ │ │    0x00200670 6e9030e8 3b8161f0 f6fa4c70 70f4a193 n.0.;.a...Lpp...
│ │ │ +  0x00200680 82e9ce90 307aaaa4 09b7aad2 c08546cc ....0z........F.
│ │ │ +  0x00200690 696c0922 87a00406 40a0c027 446f6d61 il."....@..'Doma
│ │ │ -  0x00200680 82e9ce90 3020ecf7 63cb3768 406f37e1 ....0 ..c.7h@o7.
│ │ │ -  0x00200690 ac023e60 aaa00406 40a0c027 446f6d61 ..>`....@..'Doma
│ │ │    0x002006a0 696e7390 30fd6ea5 b1b4d953 1f2a1f02 ins.0.n....S.*..
│ │ │ +  0x002006b0 3ac7586b 5e9030dd 4e22cb97 c310667e :.Xk^.0.N"....f~
│ │ │ +  0x002006c0 5311a7d7 bc4b73a0 040640a0 c0295061 S....Ks...@..)Pa
│ │ │ -  0x002006b0 3ac7586b 5e9030d3 69dd0a73 ffe7155d :.Xk^.0.i..s...]
│ │ │ -  0x002006c0 68672d7e 2e6389a0 040640a0 c0295061 hg-~.c....@..)Pa
│ │ │    0x002006d0 7273655f 61726790 3027d5f3 c716f767 rse_arg.0'.....g
│ │ │ +  0x002006e0 6bbeb1ed 1b73158e ed9030af c3a807e4 k....s....0.....
│ │ │ +  0x002006f0 dd5e0030 bee505d8 20696ea0 040640a0 .^.0.... in...@.
│ │ │ -  0x002006e0 6bbeb1ed 1b73158e ed9030de 17c322b0 k....s....0...".
│ │ │ -  0x002006f0 88e06569 1117ad9f 76c98ca0 040640a0 ..ei....v.....@.
│ │ │    0x00200700 c024506f 6c6c9030 a90a7c27 c7aaed68 .$Poll.0..|'...h
│ │ │ +  0x00200710 0d3f5af3 51c34dea 90305bf8 b5bb8c6f .?Z.Q.M..0[....o
│ │ │ +  0x00200720 7e5dd766 5f070b3f 2ef9a004 0640a0c0 ~].f_..?.....@..
│ │ │ -  0x00200710 0d3f5af3 51c34dea 9030fa42 6bbbd2c0 .?Z.Q.M..0.Bk...
│ │ │ -  0x00200720 425e03d9 4e795a72 d89aa004 0640a0c0 B^..NyZr.....@..
│ │ │    0x00200730 25506572 6d739030 c6f39256 dcdcd052 %Perms.0...V...R
│ │ │ +  0x00200740 b1a31ebd 02d1b598 90308045 a93c42c3 .........0.E.<B.
│ │ │ +  0x00200750 d3c79532 cce71e5a 40f0a004 0640a0c0 ...2...Z@....@..
│ │ │ -  0x00200740 b1a31ebd 02d1b598 903010c8 f96e45d3 .........0...nE.
│ │ │ -  0x00200750 b742dac3 d57ed8e5 c28da004 0640a0c0 .B...~.......@..
│ │ │    0x00200760 2553746f 72659030 1b0ef71c a749e1cc %Store.0.....I..
│ │ │ +  0x00200770 0b6d65db a1ccd5d5 90306f64 6f6befc7 .me......0odok..
│ │ │ +  0x00200780 76fdfb45 4e696e49 cbc5a004 0640a0c0 v..ENinI.....@..
│ │ │ -  0x00200770 0b6d65db a1ccd5d5 90303154 b20246e3 .me......01T..F.
│ │ │ -  0x00200780 acfdc1c9 06c02dcd 7c4aa004 0640a0c0 ......-.|J...@..
│ │ │    0x00200790 24446973 6b90309f 61915726 101d1b34 $Disk.0.a.W&...4
│ │ │ +  0x002007a0 c19b4540 04d3d990 30885aac 8ee1f12e ..E@....0.Z.....
│ │ │ +  0x002007b0 782e4a32 4fe8f92c f9a00406 40a0c02b x.J2O..,....@..+
│ │ │ -  0x002007a0 c19b4540 04d3d990 30808fd2 b0b9fcc6 ..E@....0.......
│ │ │ -  0x002007b0 03016276 194af1d5 5ba00406 40a0c02b ..bv.J..[...@..+
│ │ │    0x002007c0 5472616e 73616374 696f6e90 303e2e5f Transaction.0>._
│ │ │ +  0x002007d0 172ecb18 a7d387ae 1b69f764 95903061 .........i.d..0a
│ │ │ +  0x002007e0 ab7469e9 abefcb7f 4d7dce44 1bf90ba0 .ti.....M}.D....
│ │ │ -  0x002007d0 172ecb18 a7d387ae 1b69f764 95903030 .........i.d..00
│ │ │ -  0x002007e0 165b22ee e3088334 7f58185a 16f7b0a0 .["....4.X.Z....
│ │ │    0x002007f0 040640a0 c02a436f 6e6e6563 74696f6e ..@..*Connection
│ │ │    0x00200800 9030f910 6353c5a7 c0091420 b4dd1bd4 .0..cS..... ....
│ │ │ +  0x00200810 73989030 d7d5a2d7 8076b30d b9fdc99d s..0.....v......
│ │ │ +  0x00200820 c8fe4a96 a0040640 a0c02b43 6f6e6e65 ..J....@..+Conne
│ │ │ -  0x00200810 73989030 a9d46428 9a78c964 3dd6a459 s..0..d(.x.d=..Y
│ │ │ -  0x00200820 8e70e72d a0040640 a0c02b43 6f6e6e65 .p.-...@..+Conne
│ │ │    0x00200830 6374696f 6e739030 850185d3 183359cf ctions.0.....3Y.
│ │ │ +  0x00200840 b1202b4f 003a088e 9030a4e0 f393ba70 . +O.:...0.....p
│ │ │ +  0x00200850 4f74b2fb 0ae59cea 23f5a004 0640a0c0 Ot......#....@..
│ │ │ -  0x00200840 b1202b4f 003a088e 90309c57 ec281dd6 . +O.:...0.W.(..
│ │ │ -  0x00200850 090e28b2 123a30c5 bd6ba004 0640a0c0 ..(..:0..k...@..
│ │ │    0x00200860 27486973 746f7279 90307f64 208c2af6 'History.0.d .*.
│ │ │ +  0x00200870 0a970c96 7232a605 65ad9030 048bc439 ....r2..e..0...9
│ │ │ +  0x00200880 ae388287 848ac587 2fdb868a a0040640 .8....../......@
│ │ │ -  0x00200870 0a970c96 7232a605 65ad9030 795349ec ....r2..e..0ySI.
│ │ │ -  0x00200880 48a26fe9 128a4c83 caa2efd9 a0040640 H.o...L........@
│ │ │    0x00200890 a0c02750 726f6365 73739030 e815ec1f ..'Process.0....
│ │ │ +  0x002008a0 374f0292 cfa1e0df 1c1d9682 9030c21c 7O...........0..
│ │ │ +  0x002008b0 94ff2406 e3844005 07244f28 78fea004 ..$...@..$O(x...
│ │ │ -  0x002008a0 374f0292 cfa1e0df 1c1d9682 90300311 7O...........0..
│ │ │ -  0x002008b0 4e789edc 903e04e0 4e97b609 a2f9a004 Nx...>..N.......
│ │ │    0x002008c0 0640a0c0 2958656e 73746f72 65649030 .@..)Xenstored.0
│ │ │    0x002008d0 0e95bc23 9ad5a6d0 572d34de f1d7415a ...#....W-4...AZ
│ │ │ +  0x002008e0 90304b42 4162184c e68da476 a5ed85cf .0KBAb.L...v....
│ │ │ +  0x002008f0 2272a004 0640a0c0 28537464 5f657869 "r...@..(Std_exi
│ │ │ -  0x002008e0 90309cab 289463a2 ffa34e7f 48c67ad8 .0..(.c...N.H.z.
│ │ │ -  0x002008f0 605ba004 0640a0c0 28537464 5f657869 `[...@..(Std_exi
│ │ │    0x00200900 74903050 de94648b 2ccef493 33e8e0bb t.0P..d.,...3...
│ │ │    0x00200910 60293d90 3051b496 59f3a1a4 c3f50b23 `)=.0Q..Y......#
│ │ │    0x00200920 8c10b479 58a00406 40400000 00000005 ...yX...@@......
│ │ │    0x00200930 10f01f00 00000000 f0162000 00000000 .......... .....
│ │ │    0x00200940 48532300 00000000 00542300 00000000 HS#......T#.....
│ │ │    0x00200950 98672300 00000000 78792300 00000000 .g#.....xy#.....
│ │ │    0x00200960 808d2300 00000000 18942300 00000000 ..#.......#.....
```
