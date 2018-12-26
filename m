From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mprime build failure on macos 10.14.1
Date: Wed, 26 Dec 2018 15:54:04 +0000
Message-ID: <52933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52933
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mprime fails to build on macos 10.14.1; it looks like locating the compiler is the cause: `/bin/sh: gcc: command not found`

    09:44:54 ~$ nix-shell -p mprime
    these derivations will be built:
      /nix/store/7aw4gd2x2fym83a37b600cnjpc8d9sqx-mprime-29.4b7.drv
    building '/nix/store/7aw4gd2x2fym83a37b600cnjpc8d9sqx-mprime-29.4b7.drv'...
    unpacking sources
    unpacking source archive /nix/store/hlpd8n9v37khyjkrjx1x67ihsav18g3x-p95v294b7.source.zip
    gwnum/:  ucsize 7276 <> csize 0 for STORED entry
             continuing with "compressed" size value
    gwnum/amd64/:  ucsize 2244 <> csize 0 for STORED entry
             continuing with "compressed" size value
    gwnum/amd64/debug/:  ucsize 68 <> csize 0 for STORED entry
             continuing with "compressed" size value
    gwnum/amd64/release/:  ucsize 68 <> csize 0 for STORED entry
             continuing with "compressed" size value
    gwnum/debug/:  ucsize 68 <> csize 0 for STORED entry
             continuing with "compressed" size value
    gwnum/linux/:  ucsize 102 <> csize 0 for STORED entry
             continuing with "compressed" size value
    gwnum/linux64/:  ucsize 102 <> csize 0 for STORED entry
             continuing with "compressed" size value
    gwnum/macosx/:  ucsize 102 <> csize 0 for STORED entry
             continuing with "compressed" size value
    gwnum/macosx64/:  ucsize 102 <> csize 0 for STORED entry
             continuing with "compressed" size value
    gwnum/release/:  ucsize 68 <> csize 0 for STORED entry
             continuing with "compressed" size value
    linux/:  ucsize 374 <> csize 0 for STORED entry
             continuing with "compressed" size value
    linux64/:  ucsize 306 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/:  ucsize 272 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx64/:  ucsize 238 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/:  ucsize 2448 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/English.lproj/:  ucsize 136 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/Prime95.xcodeproj/:  ucsize 238 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/Prime95.xcodeproj/.svn/:  ucsize 272 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/Prime95.xcodeproj/.svn/prop-base/:  ucsize 102 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/Prime95.xcodeproj/.svn/props/:  ucsize 68 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/Prime95.xcodeproj/.svn/text-base/:  ucsize 204 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/Prime95.xcodeproj/.svn/tmp/:  ucsize 170 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/Prime95.xcodeproj/.svn/tmp/prop-base/:  ucsize 68 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/Prime95.xcodeproj/.svn/tmp/props/:  ucsize 68 <> csize 0 for STORED entry
             continuing with "compressed" size value
    macosx/Prime95/Prime95.xcodeproj/.svn/tmp/text-base/:  ucsize 68 <> csize 0 for STORED entry
             continuing with "compressed" size value
    os2/:  ucsize 136 <> csize 0 for STORED entry
             continuing with "compressed" size value
    prime95/:  ucsize 2176 <> csize 0 for STORED entry
             continuing with "compressed" size value
    prime95/amd64/:  ucsize 136 <> csize 0 for STORED entry
             continuing with "compressed" size value
    prime95/hlp/:  ucsize 2754 <> csize 0 for STORED entry
             continuing with "compressed" size value
    prime95/macosx/:  ucsize 102 <> csize 0 for STORED entry
             continuing with "compressed" size value
    prime95/macosx64/:  ucsize 102 <> csize 0 for STORED entry
             continuing with "compressed" size value
    prime95/res/:  ucsize 272 <> csize 0 for STORED entry
             continuing with "compressed" size value
    qd/:  ucsize 306 <> csize 0 for STORED entry
             continuing with "compressed" size value
    sqlite-amalgamation-3180000/:  ucsize 204 <> csize 0 for STORED entry
             continuing with "compressed" size value
    winnt/:  ucsize 442 <> csize 0 for STORED entry
             continuing with "compressed" size value
    winnt/amd64/:  ucsize 68 <> csize 0 for STORED entry
             continuing with "compressed" size value
    source root is src
    setting SOURCE_DATE_EPOCH to timestamp 1515098942 of file src/macosx64/makefile
    patching sources
    applying patch /nix/store/kvpx58cd6wdxb6a2bfsqj5fvhz4nbcx2-makefile.patch
    patching file linux/makefile
    patching file linux64/makefile
    patching file macosx64/makefile
    configuring
    no configure script, doing nothing
    building
    make: Entering directory '/private/var/folders/tb/d8vg8q8s1njg9dc8gy41ny780000gn/T/nix-build-mprime-29.4b7.drv-0/src/gwnum'
    MACOSX_DEPLOYMENT_TARGET=10.3 gcc -I.. -I../sqlite-amalgamation-3180000 -O2 -m32 -march=i686 -fno-exceptions -c -o release/cpuid.o cpuid.c
    /bin/sh: gcc: command not found
    make: *** [makemac:61: release/cpuid.o] Error 127
    make: Leaving directory '/private/var/folders/tb/d8vg8q8s1njg9dc8gy41ny780000gn/T/nix-build-mprime-29.4b7.drv-0/src/gwnum'
    builder for '/nix/store/7aw4gd2x2fym83a37b600cnjpc8d9sqx-mprime-29.4b7.drv' failed with exit code 2
    error: build of '/nix/store/7aw4gd2x2fym83a37b600cnjpc8d9sqx-mprime-29.4b7.drv' failed

### Steps to reproduce

`$ nix-shell -p mprime`

## Technical details

- system: `"x86_64-darwin"`
- host os: `Darwin 18.2.0, macOS 10.14.1`
- multi-user?: `no`
- sandbox: `no`
- version: `nix-env (Nix) 2.1.3`
- channels(abathur): `"darwin, nixpkgs-19.03pre161900.61c3169a0e1"`
- nixpkgs: `/Users/abathur/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52933
