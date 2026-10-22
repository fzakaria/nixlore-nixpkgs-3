From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: patchelf failures caused by 0.19.2
Date: Thu, 22 Oct 2026 13:46:19 +0000
Message-ID: <577387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577387
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022134619.811QMMuUk1uJYr_uOSOAk0ywa7nGTnsWP3oqrN6Q5MU@z>

`patchelf` was updated in dcd39b08ff0d6319b0cdc69dbab3df2d32213cc0.  This introduced some cases where `patchelf` would crash, or output an executable that would crash.

e.g.
```
autoFixElfFiles: using addDriverRunpath to fix /nix/store/rl7n8mx6794l9pbcj16qhpsh6vpzvz78-cuda13.4-libcufile-1.19.1.55/tools/gdsio
patchelf: patchelf.cc:547: void ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Nhdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym, Elf_Versym, Elf_Verdef, Elf_Verdaux, Elf_Verneed, Elf_Vernaux, Elf_Rel, Elf_Rela, ElfClass>::shiftFile(unsigned int, size_t, size_t) [with Elf_Ehdr = Elf64_Ehdr; Elf_Phdr = Elf64_Phdr; Elf_Shdr = Elf64_Shdr; Elf_Nhdr = Elf64_Nhdr; Elf_Addr = long unsigned int; Elf_Off = long unsigned int; Elf_Dyn = Elf64_Dyn; Elf_Sym = Elf64_Sym; Elf_Versym = short unsigned int; Elf_Verdef = Elf64_Verdef; Elf_Verdaux = Elf64_Verdaux; Elf_Verneed = Elf64_Verneed; Elf_Vernaux = Elf64_Vernaux; Elf_Rel = Elf64_Rel; Elf_Rela = Elf64_Rela; unsigned int ElfClass = 64; size_t = long unsigned int]: Assertion `splitIndex == -1' failed.
/nix/store/c9fggk6arh8c1x8fbama99crqng8wcmx-add-driver-runpath-hook/nix-support/setup-hook: line 23:   379 Aborted                    (core dumped) patchelf --set-rpath "/run/opengl-driver/lib:$origRpath" ${forceRpath:+--force-rpath} "$file"
```
```
Segmentation fault (core dumped)
Run exit: 139
```
https://github.com/NixOS/patchelf/pull/672 includes a fix related to this.

Based on this comment, it's unclear if it will solve all of the problems:

https://github.com/NixOS/patchelf/pull/672#issuecomment-6288458214

> With this PR, the Grpc.Tools patch sequence still produces invalid output or aborts:

Workaround commits that should potentially be reverted:

- [ ] 6cd13711c3e572c983ea6f908d61810acd00f3d9
  https://github.com/NixOS/nixpkgs/pull/610461
- [ ] e59d8331a8728c061160dc7a087dce3dfd564cfb
- [ ] 70ec0449ae1b034051030931d0163a4790738266
- [ ] 11dd0499746d81b7d11fa012e8bb4334b1915fde
  https://github.com/NixOS/nixpkgs/pull/610462
- [ ] 967152e4070ab72a7b510bccac2fd598602314eb
  https://github.com/NixOS/nixpkgs/pull/610492
- [ ] a5a6ed318377d5626871844cfccc18fb13f5bc70
-  ~~ac606dd05c1a71236dc1c47e7d465c79e271503a~~ (never a similar change in nixos/nixpkgs apparently?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577387
