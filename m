From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warsaw-bin: init at 2.21.1.13
Date: Sun, 29 Dec 2019 11:24:38 +0000
Message-ID: <76636.c569496397@nixpkgs.nixlore.dev>
In-Reply-To: <76636@nixpkgs.nixlore.dev>
References: <76636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76636#issuecomment-569496397
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need help with this PR: `patchelf` is core dumping.
```
[...]
searching for dependencies of /nix/store/j51wp0pwfzqckysznv3mcviyrrspy859-warsaw-bin-1.13.1.2/lib/warsaw/libasn1.so.8
  libcom_err.so.2 -> found: /nix/store/j51wp0pwfzqckysznv3mcviyrrspy859-warsaw-bin-1.13.1.2/lib/warsaw/libcom_err.so.2
  libroken.so.18 -> found: /nix/store/j51wp0pwfzqckysznv3mcviyrrspy859-warsaw-bin-1.13.1.2/lib/warsaw/libroken.so.18
setting RPATH to: /nix/store/j51wp0pwfzqckysznv3mcviyrrspy859-warsaw-bin-1.13.1.2/lib/warsaw:/nix/store/j51wp0pwfzqckysznv3mcviyrrspy859-warsaw-bin-1.13.1.2/lib/warsaw
readelf: Warning: Section 0 has an out of range sh_link value of 1179403647
readelf: Warning: Section 1 has an out of range sh_link value of 2063086862
readelf: Warning: Section 2 has an out of range sh_link value of 1815150848
readelf: Warning: Section 3 has an out of range sh_link value of 3291020291
readelf: Warning: Section 4 has an out of range sh_link value of 2186062118
readelf: Warning: Section 4 has an out of range sh_info value of 2500426248
readelf: Warning: Section 5 has an out of range sh_link value of 35064473
readelf: Warning: Section 5 has an out of range sh_info value of 1016277528
readelf: Warning: Section 6 has an out of range sh_link value of 2916220709
readelf: Warning: Section 7 has an out of range sh_link value of 840957745
readelf: Error: no .dynamic section in the dynamic segment
searching for dependencies of /nix/store/j51wp0pwfzqckysznv3mcviyrrspy859-warsaw-bin-1.13.1.2/lib/warsaw/wsftuan.so
patchelf: patchelf.cc:320: void ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym>::parse() [with Elf_Ehdr = Elf64_Ehdr; Elf_Phdr = Elf64_Phdr; Elf_Shdr = Elf64_Shdr; Elf_Addr = long unsigned int; Elf_Off = long unsigned int; Elf_Dyn = Elf64_Dyn; Elf_Sym = Elf64_Sym]: Assertion `shstrtabIndex < shdrs.size()' failed.
/nix/store/pppb56q4gdzrx23fcxarhzym1ya9x626-auto-patchelf-hook/nix-support/setup-hook: line 101:  1922 Aborted                 (core dumped) patchelf --remove-rpath "$toPatch"
```
