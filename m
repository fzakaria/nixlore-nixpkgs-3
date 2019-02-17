From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: john the ripper segfaults
Date: Sun, 17 Feb 2019 23:20:42 +0000
Message-ID: <55971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55971
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
john is unusable because it dumps core.
```
$ john passwd
Illegal instruction (Speicherabzug geschrieben)
```
```
(gdb) file /home/mcd/.nix-profile/bin/john
Reading symbols from /home/mcd/.nix-profile/bin/john...(no debugging symbols found)...done.
(gdb) run  passwd
Starting program: /nix/store/p3m96qzdxidgj5f1xz8wv45h74c2hfnd-user-environment/bin/john passwd
warning: File "/nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libthread_db-1.0.so" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libthread_db-1.0.so
line to your configuration file "/home/mcd/.gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/mcd/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
warning: Unable to find libthread_db matching inferior's thread library, thread debugging will not be available.

Program received signal SIGILL, Illegal instruction.
0x00000000005fe3f0 in ?? ()
(gdb) bt
#0  0x00000000005fe3f0 in ?? ()
#1  0x00000000005e489e in ?? ()
#2  0x00000000005e586d in ?? ()
#3  0x00007ffff608db8e in __libc_start_main ()
   from /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libc.so.6
#4  0x0000000000406f7a in ?? ()
(gdb) disassemble 
No function contains program counter for selected frame.
```


### Steps to reproduce

install john from the 18.03 or 18.09 channel.
run `john --test`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.90, NixOS, 18.03.133400.138f2cc707d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(mcd): `"n1809-18.09.2137.168cbb39691"`
 - channels(root): `"nixos-18.03, n1809-18.09.2203.9bd45dddf81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55971
