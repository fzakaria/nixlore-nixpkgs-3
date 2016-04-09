From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ums 5.4.0 -> 6.2.2
Date: Sat, 09 Apr 2016 16:12:01 +0000
Message-ID: <14555.c207814003@nixpkgs.nixlore.dev>
In-Reply-To: <14555@nixpkgs.nixlore.dev>
References: <14555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14555#issuecomment-207814003
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I noticed is that UMS bundles his own version of ffmpeg which we might want to replace with our own, but it's not a blocker for this PR.

Patchelf is also failing against the /nix/store/xhazwfmy2cxmfzhz4rlys11qsf76zs2l-ums-6.2.2/linux/tsMuxeR static binary for some reason.
```
shrinking /nix/store/xhazwfmy2cxmfzhz4rlys11qsf76zs2l-ums-6.2.2/linux/tsMuxeR
patchelf: patchelf.cc:320: void ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym>::parse() [with Elf_Ehdr = Elf32_Ehdr; Elf_Phdr = Elf32_Phdr; Elf_Shdr = Elf32_Shdr; Elf_Addr = unsigned int; Elf_Off = unsigned int; Elf_Dyn = Elf32_Dyn; Elf_Sym = Elf32_Sym]: Assertion `shstrtabIndex < shdrs.size()' failed.
/nix/store/aazfwly4r1hcxlx5y18ii3s8ir26h66f-patchelf-0.9/nix-support/setup-hook: line 7:    97 Aborted                 (core dumped) patchelf --shrink-rpath "$i"
```
