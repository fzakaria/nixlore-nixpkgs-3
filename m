From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lazarus: Unable to compile any program
Date: Tue, 23 Oct 2018 10:29:31 +0000
Message-ID: <48871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48871
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Either I can't figure out how to properly install and setup `lazarus` or it's unable to compile even the default project. Here's the compile log:

> Hint: (11030) Start of reading config file /nix/store/gsr2kmmmixs2fkb1b7b88rcnk6ppbdzl-fpc-3.0.0/lib/fpc/etc/fpc.cfg
> Hint: (11031) End of reading config file /nix/store/gsr2kmmmixs2fkb1b7b88rcnk6ppbdzl-fpc-3.0.0/lib/fpc/etc/fpc.cfg
> Free Pascal Compiler version 3.0.0 [2018/08/22] for x86_64
> Copyright (c) 1993-2015 by Florian Klaempfl and others
> (1002) Target OS: Linux for x86-64
> (3104) Compiling /home/bt1cn/tmp/project1.lpr
> (3104) Compiling unit1.pas
> (9022) Compiling resource /home/bt1cn/tmp/lib/x86_64-linux/project1.or
> (9015) Linking /home/bt1cn/tmp/project1
> /home/bt1cn/tmp/project1.lpr(20,1) Warning: (9034) "crti.o" not found, this will probably cause a linking failure
> /home/bt1cn/tmp/project1.lpr(20,1) Warning: (9034) "crtn.o" not found, this will probably cause a linking failure
> /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/ld: warning: /home/bt1cn/tmp/link.res contains output sections; did you forget -T?
> /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/ld: '-rpath kann nicht gefunden werden: No such file or directory
> /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/ld: /nix/store/wfi579skcxk9shpkl78xczivma4wmxc4-lazarus-1.8.4/lib64 kann nicht gefunden werden: No such file or directory
> /home/bt1cn/tmp/project1.lpr(20,1) Error: (9013) Error while linking
> /home/bt1cn/tmp/project1.lpr(20,1) Fatal: (10026) There were 1 errors compiling module, stopping
> Fatal: (1018) Compilation aborted
> Error: /nix/store/gsr2kmmmixs2fkb1b7b88rcnk6ppbdzl-fpc-3.0.0/bin/ppcx64 returned an error exitcode

### Steps to reproduce
- `nix-shell -p lazarus -p fpc -p gdb '<nixpkgs>'`
- `startlazarus`
- press [Start IDE]
- press the Start button (or F9) to compile the default project

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.14, NixOS, 18.09.git.c06f530 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(bt1cn): `""`
 - channels(root): `"nixos-18.09.892.c06f5302f63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48871
