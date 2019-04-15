From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtermkey: 0.20 -> 0.22
Date: Mon, 15 Apr 2019 07:39:01 +0000
Message-ID: <59570.c483141806@nixpkgs.nixlore.dev>
In-Reply-To: <59570@nixpkgs.nixlore.dev>
References: <59570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59570#issuecomment-483141806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly suspect this is breaking neovim:
```
$ gdb --args nvim -u NONE
GNU gdb (GDB) 8.2.1
Copyright (C) 2018 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from nvim...(no debugging symbols found)...done.
(gdb) bt
No stack.
(gdb) r
Starting program: /nix/store/pmllaiby3l9vkgjxc4hfzwn5jxdg1a4f-neovim-unwrapped-0.3.4/bin/nvim -u NONE
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libthread_db.so.1".
[New Thread 0x7fffee9e8700 (LWP 23748)]

Thread 2 "nvim" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffee9e8700 (LWP 23748)]
0x00007ffff7939fa6 in __strcmp_sse2_unaligned () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
(gdb) bt
#0  0x00007ffff7939fa6 in __strcmp_sse2_unaligned () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
#1  0x00000000004f4939 in strequal ()
#2  0x0000000000573e7a in tui_tk_ti_getstr ()
#3  0x00007ffff7f35394 in try_load_terminfo_key () from /nix/store/b4dvpcp8bavqd7hpfvgg9ncjz5c9jxkm-libtermkey-0.22/lib/libtermkey.so.1
#4  0x00007ffff7f356bf in start_driver () from /nix/store/b4dvpcp8bavqd7hpfvgg9ncjz5c9jxkm-libtermkey-0.22/lib/libtermkey.so.1
#5  0x00007ffff7f31e16 in termkey_start () from /nix/store/b4dvpcp8bavqd7hpfvgg9ncjz5c9jxkm-libtermkey-0.22/lib/libtermkey.so.1
#6  0x0000000000579ca8 in term_input_init ()
#7  0x0000000000579e23 in tui_main ()
#8  0x00007ffff7f7def7 in start_thread () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libpthread.so.0
#9  0x00007ffff799f22f in clone () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
```
Please hold this update until the crash/issue is resolved!
