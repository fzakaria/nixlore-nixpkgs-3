From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: remove useless patchelfUnstable build input
Date: Fri, 28 Sep 2018 15:17:56 +0000
Message-ID: <47461.c425469770@nixpkgs.nixlore.dev>
In-Reply-To: <47461@nixpkgs.nixlore.dev>
References: <47461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47461#issuecomment-425469770
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha! Okay sure if my PR is needed to fix this then arguably it never did anything and since it seems to work regardless....

Even so I kinda would like to stop the production of errors like this (copied from Borg output above):
```
patchelf: patchelf.cc:1046: void ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym>::modifyRPath(ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym>::RPathOp, std::__cxx11::string) [with Elf_Ehdr = Elf32_Ehdr; Elf_Phdr = Elf32_Phdr; Elf_Shdr = Elf32_Shdr; Elf_Addr = unsigned int; Elf_Off = unsigned int; Elf_Dyn = Elf32_Dyn; Elf_Sym = Elf32_Sym; std::__cxx11::string = std::__cxx11::basic_string<char>]: Assertion `strTabAddr == rdi(shdrDynStr.sh_addr)' failed.

/nix/store/bqp3d4yhpx6h60fv8jww5id0nkm44034-patchelf-0.9/nix-support/setup-hook: line 7: 23193 Aborted


```
which is what that PR resolves, if a bit messily.  Honestly I'm good with this if we don't like the approach/fix proposed there, but in absence of pushback prefer avoiding the errors and aborted processes.
