From: "Capt0rr" <Capt0rr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install libgcc on OSX
Date: Mon, 04 Feb 2019 12:40:47 +0000
Message-ID: <55197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55197
X-GitHub-Login: Capt0rr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
...
/nix/store/n1qd46455584z4w406nwma0sx5n1hlf9-clang-wrapper-5.0.2/bin/clang -g -O2 -O2  -DIN_GCC    -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -mmacosx-version-min=10.5 -pipe -fno-common -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector   -mmacosx-version-min=10.5 -pipe -fno-common -I. -I. -I../../.././gcc -I/private/var/folders/5g/t_mb3sq922jg7qfk2_6g0s6w0000gp/T/nix-build-libgcc-7.4.0.drv-0/gcc-7.4.0/libgcc -I/private/var/folders/5g/t_mb3sq922jg7qfk2_6g0s6w0000gp/T/nix-build-libgcc-7.4.0.drv-0/gcc-7.4.0/libgcc/. -I/private/var/folders/5g/t_mb3sq922jg7qfk2_6g0s6w0000gp/T/nix-build-libgcc-7.4.0.drv-0/gcc-7.4.0/libgcc/../gcc -I/private/var/folders/5g/t_mb3sq922jg7qfk2_6g0s6w0000gp/T/nix-build-libgcc-7.4.0.drv-0/gcc-7.4.0/libgcc/../include  -DHAVE_CC_TLS  -o _muldi3.o -MT _muldi3.o -MD -MP -MF _muldi3.dep -DL_muldi3 -c /private/var/folders/5g/t_mb3sq922jg7qfk2_6g0s6w0000gp/T/nix-build-libgcc-7.4.0.drv-0/gcc-7.4.0/libgcc/libgcc2.c -fvisibility=hidden -DHIDE_EXPORTS
clang-5.0: error: unknown argument: '-fbuilding-libgcc'
make: *** [Makefile:491: _muldi3.o] Error 1
builder for '/nix/store/9jdk0qm8a6mglrki70qw9spzsqh30fz7-libgcc-7.4.0.drv' failed with exit code 2
error: build of '/nix/store/9jdk0qm8a6mglrki70qw9spzsqh30fz7-libgcc-7.4.0.drv' failed
```


### Steps to reproduce
`nix-env -i libgcc`


## Technical details
```
zsh> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(gvolkov): `"nixpkgs-19.03pre167327.11cf7d6e1ff"`
 - nixpkgs: `/Users/gvolkov/.nix-defexpr/channels/nixpkgs`
```

`nix-env -i gcc` succeeds fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55197
