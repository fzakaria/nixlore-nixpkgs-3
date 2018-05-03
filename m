From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mongodb segfaults after channel update (18.03)
Date: Thu, 03 May 2018 06:58:42 +0000
Message-ID: <39816.c386206428@nixpkgs.nixlore.dev>
In-Reply-To: <39816@nixpkgs.nixlore.dev>
References: <39816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39816#issuecomment-386206428
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more debug info
```
Reading symbols from /nix/store/s2f7xpsm177d1gn75ybqyiad7nb27frx-mongodb-3.4.10/bin/mongod...(no debugging symbols found)...done.
(gdb) r
Starting program: /nix/store/s2f7xpsm177d1gn75ybqyiad7nb27frx-mongodb-3.4.10/bin/mongod 

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff7de36f3 in _dl_relocate_object () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2
(gdb) bt full
#0  0x00007ffff7de36f3 in _dl_relocate_object () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2
No symbol table info available.
#1  0x00007ffff7ddbefa in dl_main () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2
No symbol table info available.
#2  0x00007ffff7df0579 in _dl_sysdep_start () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2
No symbol table info available.
#3  0x00007ffff7dd9d4a in _dl_start () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2
No symbol table info available.
#4  0x00007ffff7dd8ea8 in _start () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2
No symbol table info available.
#5  0x0000000000000001 in ?? ()
No symbol table info available.
#6  0x00007fffffffe0af in ?? ()
No symbol table info available.
#7  0x0000000000000000 in ?? ()
No symbol table info available.
(gdb) quit
```
