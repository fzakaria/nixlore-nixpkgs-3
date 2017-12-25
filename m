From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 25 Dec 2017 01:07:20 +0000
Message-ID: <26805.c353811274@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-353811274
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, and this is less urgent cause no mass rebuild, I am not sure what the "emulation" GNU ld is supposed to use for MIPS (in particular our old fuloong mini-pc platform).

I don't know if this helps as it's not the fuloong specifically, but I'd guess that most people who would want to compile for MIPS are targetting consumer broadband routers and the like, of the kind that usually run DD-WRT or OpenWRT or one of those types of thing (it's certainly what I plan to do ;-).  To that end, I installed binutils from openwrt on my mips32 router and it says

```
ld: supported targets: elf32-tradlittlemips elf32-tradbigmips ecoff-littlemips ecoff-bigmips elf32-ntradlittlemips elf64-tradlittlemips elf32-ntradbigmips elf64-tradbigmips elf64-little elf64-big elf32-little elf32-big srec symbolsrec verilog tekhex binary ihex
ld: supported emulations: elf32ltsmip elf32btsmip elf32ltsmipn32 elf64ltsmip elf32btsmipn32 elf64btsmip
```

which agrees with https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=blob;f=ld/configure.tgt;h=89f7bbfcbe0afec3c690966811df04e3588a8d55;hb=HEAD
