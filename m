From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lazarus: Unable to compile any program
Date: Sat, 12 Sep 2020 13:26:50 +0000
Message-ID: <48871.c691487723@nixpkgs.nixlore.dev>
In-Reply-To: <48871@nixpkgs.nixlore.dev>
References: <48871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48871#issuecomment-691487723
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retried this on my NixOS system.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.195, NixOS, 20.03.2855.31827921288 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2855.31827921288"`
 - channels(bt1cn): `"unstable-20.09pre239318.c59ea8b8a0e, stable-19.09.1686.69ed29f5f41"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

`nix-shell -p lazarus -p fpc -p gdb '<unstable>'`

This unfortunately *still* gives me the error from the initial comment.

  Error log
```
Compile Project, Target: /home/bt1cn/tmp/project1: Exit code 256, Errors: 1, Warnings: 2
project1.lpr(20,1) Warning: "crti.o" not found, this will probably cause a linking failure
project1.lpr(20,1) Warning: "crtn.o" not found, this will probably cause a linking failure
/nix/store/hrkc2sf2883l16d5yq3zg0y339kfw4xv-binutils-2.31.1/bin/ld: warning: /home/bt1cn/tmp/link.res contains output sections; did you forget -T?
/nix/store/hrkc2sf2883l16d5yq3zg0y339kfw4xv-binutils-2.31.1/bin/ld: cannot find '-rpath: No such file or directory
/nix/store/hrkc2sf2883l16d5yq3zg0y339kfw4xv-binutils-2.31.1/bin/ld: cannot find /nix/store/nr1wrkl9mh329w4hbi2ajmqfl09jxllp-lazarus-1.8.4/lib64: No such file or directory
project1.lpr(20,1) Error: Error while linking
```
I'm unsure what's going on here, unless I'm missing something? My `unstable` channel's HEAD commit is dated 20. August and should already contain #88839.
