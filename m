From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Tue, 23 Apr 2019 19:33:43 +0000
Message-ID: <58606.c485943492@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-485943492
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 the file is an archive with ARM 32-bit files in it, _but_ only the first file in the archive has the `Machine` field stripped off. This is what I get from `readelf`:
```
File: /nix/store/w0jzgdq9rl8nbhwhbr3rwglg7cvsqvnn-armv7l-unknown-linux-gnueabihf-stage-static-gcc-7.4.0/lib/gcc/armv7l
-unknown-linux-gnueabihf/7.4.0/libgcc.a(_thumb1_case_sqi.o)
ELF Header:
  Magic:   7f 45 4c 46 01 01 01 00 00 00 00 00 00 00 00 00 
  Class:                             ELF32
  Data:                              2's complement, little endian
  Version:                           1 (current)
  OS/ABI:                            UNIX - System V
  ABI Version:                       0
  Type:                              REL (Relocatable file)
  Machine:                           None
  Version:                           0x1
  Entry point address:               0x0
  Start of program headers:          0 (bytes into file)
  Start of section headers:          340 (bytes into file)
  Flags:                             0x5000000
  Size of this header:               52 (bytes)
  Size of program headers:           0 (bytes)
  Number of program headers:         0
  Size of section headers:           40 (bytes)
  Number of section headers:         9
  Section header string table index: 8
```

this is the same problem I ran into when cross compiling rust libs: https://github.com/NixOS/nixpkgs/pull/56540#issuecomment-471992249

maybe if that field was `ARM` like the other object files in that archive, then everything would work.

EDIT: not sure how the strip process works now, but maybe it should unpack archive files and strip individually? Or just be changed somehow to accommodate

EDIT 2: it seems that running the host's `strip` is what mangles the file, but running `armv7l-unknown-linux-gnueabihf-strip` is fine. but I'm not sure if `gcc` has that tool available in its `static` stage.

EDIT 3: maybe this means I need to set `dontStripHost=1`
