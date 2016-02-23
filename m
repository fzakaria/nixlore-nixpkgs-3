From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pyelftools: init at 0.23
Date: Tue, 23 Feb 2016 20:19:48 +0000
Message-ID: <13397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13397
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`.
- [x] Built on platform(s): x86_64.
- [x] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Tested locally for python2.7 and python3.4:

``` bash
 ~ $ nix-shell -I nixpkgs=/home/igor/nixpkgs -p python2Packages.pyelftools
[nix-shell:~]$ which python2
/nix/store/m3m0rrj9xjf5960cf04wl8w9xcah4p70-python-2.7.11/bin/python2

[nix-shell:~]$ python2
Python 2.7.11 (default, Dec  5 2015, 19:47:20) 
[GCC 4.9.3] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import elftools.elf.elffile as ELF
>>> elff = ELF.ELFFile(open('/nix/store/m3m0rrj9xjf5960cf04wl8w9xcah4p70-python-2.7.11/bin/python2', 'rb'))
>>> elff.header
Container({'e_flags': 0, 'e_shoff': 3872, 'e_phoff': 64, 'e_shnum': 29, 'e_entry': 4196528, 'e_version': 'EV_CURRENT', 'e_machine': 'EM_X86_64', 'e_phnum': 9, 'e_shentsize': 64, 'e_ident': Container({'EI_DATA': 'ELFDATA2LSB', 'EI_OSABI': 'ELFOSABI_SYSV', 'EI_VERSION': 'EV_CURRENT', 'EI_CLASS': 'ELFCLASS64', 'EI_ABIVERSION': 0, 'EI_MAG': [127, 69, 76, 70]}), 'e_type': 'ET_EXEC', 'e_phentsize': 56, 'e_shstrndx': 26, 'e_ehsize': 64})
>>> 
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13397
base-commit: 2d5d0df8f10cee45cc92176cb13da2d32c05d075
