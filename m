From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelf: 0.10-pre-20180108 -> 0.10-pre-20180509, minor touchup
Date: Wed, 22 Aug 2018 11:19:40 +0000
Message-ID: <45449.c414998710@nixpkgs.nixlore.dev>
In-Reply-To: <45449@nixpkgs.nixlore.dev>
References: <45449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45449#issuecomment-414998710
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`virtualbox` uses `patchelfUnstable`. When I build it locally with this update, the build succeeds but there's a weird error message:
```
shrinking /nix/store/yrymjmjwrdzahkh7q4vv7sfg88517ddd-virtualbox-5.2.14/libexec/virtualbox/tstDeviceStructSizeRC.debug
patchelf: patchelf.cc:1046: void ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym>::modifyRPath(ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym>::RPathOp, std::__cxx11::string) [with Elf_Ehdr = Elf32_Ehdr; Elf_Phdr = Elf32_Phdr; Elf_Shdr = Elf32_Shdr; Elf_Addr = unsigned int; Elf_Off = unsigned int; Elf_Dyn = Elf32_Dyn; Elf_Sym = Elf32_Sym; std::__cxx11::string = std::__cxx11::basic_string<char>]: Assertion `strTabAddr == rdi(shdrDynStr.sh_addr)' failed.
/nix/store/2bqrk870k6l67mddrasm7984zxp2i5ya-patchelf-0.10-pre-20180509/nix-support/setup-hook: line 7: 23173 Aborted                 patchelf --shrink-rpath "$i"
shrinking /nix/store/yrymjmjwrdzahkh7q4vv7sfg88517ddd-virtualbox-5.2.14/libexec/virtualbox/tstVMStructRC.debug
strange: no string table

```
This doesn't occur in the latest hydra build https://hydra.nixos.org/build/79996175 , so it might be caused by the `patchelfUnstable` update. Not sure it's really an issue though.
