From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Sun, 20 Jan 2019 16:22:29 +0000
Message-ID: <11698.c455880121@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-455880121
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There also seems to be a segmentation fault when running `raco exe`:

```console
$ gdb --args sh raco exe src/nix-sysdig.rkt
(gdb) set follow-fork-mode child
(gdb) r
Starting program: /nix/store/00aqq7zm73ca5rck3k4yf4z339lxzy2w-bash-interactive-4.4-p23/bin/sh raco exe src/nix-sysdig.rkt
process 18464 is executing new program: /nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin/bash
process 18464 is executing new program: /nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin/bash
process 18464 is executing new program: /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/bin/.racket-wrapped
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/fivq0nbggp4y8mhy3ixprqd7qyn1hy2j-glibc-2.27/lib/libthread_db.so.1".
[New Thread 0x7ffff7e6b700 (LWP 18473)]

Thread 1 ".raco-wrapped" received signal SIGSEGV, Segmentation fault.
0x00007ffff784927c in scheme_gmp_tls_unload ()
   from /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/lib/libracket3m-7.1.so
(gdb) bt
#0  0x00007ffff784927c in scheme_gmp_tls_unload ()
   from /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/lib/libracket3m-7.1.so
#1  0x00007ffff7a12433 in ?? () from /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/lib/libracket3m-7.1.so
#2  0x00007ffff7a51c37 in ?? () from /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/lib/libracket3m-7.1.so
#3  0x00007ffff7a53f11 in ?? () from /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/lib/libracket3m-7.1.so
#4  0x00007ffff7a552fc in ?? () from /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/lib/libracket3m-7.1.so
#5  0x00007ffff785348c in ?? () from /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/lib/libracket3m-7.1.so
#6  0x00007ffff7853db0 in scheme_hash_set_w_key_wraps ()
   from /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/lib/libracket3m-7.1.so
#7  0x00007ffff790e7e4 in ?? () from /nix/store/5qvx0zdd1ajb6mx4fc32caf8h39lpvc9-racket-7.1/lib/libracket3m-7.1.so
#8  0x00007ffff7e6331f in ?? ()
#9  0x00007fffedc7df58 in ?? ()
#10 0x00007ffff7e1e7f9 in ?? ()
#11 0x00007fffffff6fb0 in ?? ()
#12 0x00007ffff7fee748 in ?? ()
#13 0x00007fffffff6d98 in ?? ()
```
