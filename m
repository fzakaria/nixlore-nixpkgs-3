From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autoPatchelfHook skips position-independent executables
Date: Sat, 13 Oct 2018 18:17:58 +0000
Message-ID: <48330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48330
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`autoPatchelfHook` determines which executables it should patch via:

```sh
isExecutable() {
    readelf -h "$1" 2> /dev/null | grep -q '^ *Type: *EXEC\>'
}
```

However, PIEs have a type of `DYN`, as in:

```
$ readelf -h result/build-tools/28.0.3/zipalign
ELF Header:
  Magic:   7f 45 4c 46 02 01 01 00 00 00 00 00 00 00 00 00 
  Class:                             ELF64
  Data:                              2's complement, little endian
  Version:                           1 (current)
  OS/ABI:                            UNIX - System V
  ABI Version:                       0
  Type:                              DYN (Shared object file)
  Machine:                           Advanced Micro Devices X86-64
  Version:                           0x1
  Entry point address:               0x5350
  Start of program headers:          241664 (bytes into file)
  Start of section headers:          198080 (bytes into file)
  Flags:                             0x0
  Size of this header:               64 (bytes)
  Size of program headers:           56 (bytes)
  Number of program headers:         10
  Size of section headers:           64 (bytes)
  Number of section headers:         32
  Section header string table index: 27
```

Questions:

- Should `autoPatchelfHook` also patch PIEs? An alternative is to just call `autoPatchelfFile` manually, but I'm having trouble finding out how to run it in the correct phase.
- Is there even a reliable way to distinguish between shared libraries and PIEs? I know _in general_, shared libs don't have an `.interp` section, but is this a reliable enough assumption?

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48330
