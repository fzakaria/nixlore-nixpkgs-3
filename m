From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyelftools: init at 0.23
Date: Wed, 24 Feb 2016 19:29:36 +0000
Message-ID: <13397.c188418937@nixpkgs.nixlore.dev>
In-Reply-To: <13397@nixpkgs.nixlore.dev>
References: <13397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13397#issuecomment-188418937
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, tests are performed against system-wide readelf that has different output. This problem is discussed in the ticket that I've pointed within code comment. I also changed checkPhase. Now it is similar to the pyelftools travis-ci setting file. It seems they don't use tox for CI as I supposed before.

I've checked build/import for these interpreters: 27, 33, 34, 35

``` bash
[21:36] igor@igor-pc tmp $ for VER in 27; do nix-shell -I nixpkgs=/home/igor/nixpkgs/ -p python${VER}Packages.pyelftools --run 'which python2; python2 -c "import elftools.elf.elffile as ELF; elff = ELF.ELFFile(open(\""`which which`"\",\"rb\")); print(elff.header)"'; done
/nix/store/m3m0rrj9xjf5960cf04wl8w9xcah4p70-python-2.7.11/bin/python2
Container({'e_flags': 0, 'e_shoff': 21776, 'e_phoff': 64, 'e_shnum': 29, 'e_entry': 4200912, 'e_version': 'EV_CURRENT', 'e_machine': 'EM_X86_64', 'e_phnum': 9, 'e_shentsize': 64, 'e_ident': Container({'EI_DATA': 'ELFDATA2LSB', 'EI_OSABI': 'ELFOSABI_SYSV', 'EI_VERSION': 'EV_CURRENT', 'EI_CLASS': 'ELFCLASS64', 'EI_ABIVERSION': 0, 'EI_MAG': [127, 69, 76, 70]}), 'e_type': 'ET_EXEC', 'e_phentsize': 56, 'e_shstrndx': 26, 'e_ehsize': 64})
[21:37] igor@igor-pc tmp $ for VER in 33 34 35; do nix-shell -I nixpkgs=/home/igor/nixpkgs/ -p python${VER}Packages.pyelftools --run 'which python3; python3 -c "import elftools.elf.elffile as ELF; elff = ELF.ELFFile(open(\""`which which`"\",\"rb\")); print(elff.header)"'; done
/nix/store/1y16mlrkbs75qpk9f7n5anmlaj8i6cci-python3-3.3.6/bin/python3
Container({'e_ident': Container({'EI_CLASS': 'ELFCLASS64', 'EI_DATA': 'ELFDATA2LSB', 'EI_OSABI': 'ELFOSABI_SYSV', 'EI_VERSION': 'EV_CURRENT', 'EI_ABIVERSION': 0, 'EI_MAG': [127, 69, 76, 70]}), 'e_shstrndx': 26, 'e_phentsize': 56, 'e_machine': 'EM_X86_64', 'e_shnum': 29, 'e_phnum': 9, 'e_type': 'ET_EXEC', 'e_phoff': 64, 'e_entry': 4200912, 'e_ehsize': 64, 'e_shoff': 21776, 'e_flags': 0, 'e_shentsize': 64, 'e_version': 'EV_CURRENT'})
/nix/store/cdifdmrk87ssx6l8nblfdq08bhb39cky-python3-3.4.4/bin/python3
Container({'e_phentsize': 56, 'e_shstrndx': 26, 'e_ident': Container({'EI_ABIVERSION': 0, 'EI_VERSION': 'EV_CURRENT', 'EI_OSABI': 'ELFOSABI_SYSV', 'EI_MAG': [127, 69, 76, 70], 'EI_CLASS': 'ELFCLASS64', 'EI_DATA': 'ELFDATA2LSB'}), 'e_ehsize': 64, 'e_flags': 0, 'e_entry': 4200912, 'e_phoff': 64, 'e_shoff': 21776, 'e_phnum': 9, 'e_machine': 'EM_X86_64', 'e_shentsize': 64, 'e_version': 'EV_CURRENT', 'e_type': 'ET_EXEC', 'e_shnum': 29})
/nix/store/dv9s7bkzkxvqz1c7r351x01ni74zjix4-python3-3.5.1/bin/python3
Container({'e_type': 'ET_EXEC', 'e_machine': 'EM_X86_64', 'e_phoff': 64, 'e_version': 'EV_CURRENT', 'e_shentsize': 64, 'e_phnum': 9, 'e_flags': 0, 'e_shnum': 29, 'e_ehsize': 64, 'e_shoff': 21776, 'e_ident': Container({'EI_VERSION': 'EV_CURRENT', 'EI_OSABI': 'ELFOSABI_SYSV', 'EI_MAG': [127, 69, 76, 70], 'EI_DATA': 'ELFDATA2LSB', 'EI_CLASS': 'ELFCLASS64', 'EI_ABIVERSION': 0}), 'e_entry': 4200912, 'e_phentsize': 56, 'e_shstrndx': 26})
```

@zimbatm thanks for the help with building.
