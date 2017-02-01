From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchelf fails in chromium 56 build with widevine plugin
Date: Wed, 01 Feb 2017 03:52:50 +0000
Message-ID: <22333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22333
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building with widevine support, the build fails with
```
building path(s) ‘/nix/store/bgdf5m5alk1s3zj0yh71w95064ycnbzv-chromium-binary-plugin-widevine’
unpacking sources
unpacking source archive /nix/store/y6isy6a9zgyf89gf5sbw800a5m6vbw8z-google-chrome-stable_56.0.2924.76-1_amd64.deb
source root is plugins
setting SOURCE_DATE_EPOCH to timestamp 1485314143 of file plugins/libwidevinecdmadapter.so
patching sources
patchelf: patchelf.cc:1046: void ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym>::modifyRPath(ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym>::RPathOp, std::__cxx11::string) [with Elf_Ehdr = Elf64_Ehdr; Elf_Phdr = Elf64_Phdr; Elf_Shdr = Elf64_Shdr; Elf_Addr = long unsigned int; Elf_Off = long unsigned int; Elf_Dyn = Elf64_Dyn; Elf_Sym = Elf64_Sym; std::__cxx11::string = std::__cxx11::basic_string<char>]: Assertion `strTabAddr == rdi(shdrDynStr.sh_addr)' failed.
                                                                                                                                                                                                                                          /nix/store/aqafkcxpw23kk9fp2bavyczck4nnh9m1-stdenv/setup: line 882: 24780 Aborted                 patchelf --set-rpath "/nix/store/jar52969wyf10sh2wj62ipfjiw7xaq2j-gcc-5.4.0-lib/lib64:/nix/store/jar52969wyf10sh2wj62ipfjiw7xaq2j-gcc-5.4.0-lib/lib" "$sofile"
                                                                                                                                                                                                                                          builder for ‘/nix/store/6vpbpc2dyp73ys9zsf52ms1r99qksq8b-chromium-binary-plugin-widevine.drv’ failed with exit code 134
```
The failure looks like an error in patchelf.

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22333
