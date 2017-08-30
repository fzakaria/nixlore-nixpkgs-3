From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can a binary that link to hard-code path libraries be wrap/patch to make it able to run?
Date: Wed, 30 Aug 2017 14:29:59 +0000
Message-ID: <28745.c326008545@nixpkgs.nixlore.dev>
In-Reply-To: <28745@nixpkgs.nixlore.dev>
References: <28745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28745#issuecomment-326008545
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    $ readelf -l SC2_x64 

    Elf file type is EXEC (Executable file)
    Entry point 0x5ed2b0
    There are 10 program headers, starting at offset 64

    Program Headers:
      Type           Offset             VirtAddr           PhysAddr
                    FileSiz            MemSiz              Flags  Align
      PHDR           0x0000000000000040 0x0000000000400040 0x0000000000400040
                    0x0000000000000230 0x0000000000000230  R E    0x8
      INTERP         0x0000000000000270 0x0000000000400270 0x0000000000400270
                    0x000000000000001c 0x000000000000001c  R      0x1
          [Requesting program interpreter: /lib64/ld-linux-x86-64.so.2]
      LOAD           0x0000000000000000 0x0000000000400000 0x0000000000400000
                    0x0000000003490e90 0x0000000003490e90  R E    0x200000
      LOAD           0x0000000003491430 0x0000000003a91430 0x0000000003a91430
                    0x0000000000012d60 0x0000000003f44ef0  RW     0x200000
      DYNAMIC        0x0000000003496dd0 0x0000000003a96dd0 0x0000000003a96dd0
                    0x0000000000000220 0x0000000000000220  RW     0x8
      NOTE           0x000000000000028c 0x000000000040028c 0x000000000040028c
                    0x0000000000000044 0x0000000000000044  R      0x4
      TLS            0x0000000003491430 0x0000000003a91430 0x0000000003a91430
                    0x0000000000000005 0x00000000000021c0  R      0x10
      GNU_EH_FRAME   0x000000000297d8bc 0x0000000002d7d8bc 0x0000000002d7d8bc
                    0x0000000000157b0c 0x0000000000157b0c  R      0x4
      GNU_STACK      0x0000000000000000 0x0000000000000000 0x0000000000000000
                    0x0000000000000000 0x0000000000000000  RW     0x10
      GNU_RELRO      0x0000000003491430 0x0000000003a91430 0x0000000003a91430
                    0x0000000000005bd0 0x0000000000005bd0  R      0x1

    Section to Segment mapping:
      Segment Sections...
      00     
      01     .interp 
      02     .interp .note.ABI-tag .note.gnu.build-id .gnu.hash .dynsym .dynstr .gnu.version .gnu.version_r .rela.dyn .rela.plt .init .plt .plt.got .text .fini .rodata .eh_frame_hdr .eh_frame .gcc_except_table 
      03     .tdata .init_array .fini_array .jcr .dynamic .got .got.plt .data .bss 
      04     .dynamic 
      05     .note.ABI-tag .note.gnu.build-id 
      06     .tdata .tbss 
      07     .eh_frame_hdr 
      08     
      09     .tdata .init_array .fini_array .jcr .dynamic .got
