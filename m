From: "dmeijboom" <dmeijboom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: use autoPatchelfHook
Date: Sat, 07 Mar 2020 10:26:10 +0000
Message-ID: <81918.c596072093@nixpkgs.nixlore.dev>
In-Reply-To: <81918@nixpkgs.nixlore.dev>
References: <81918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81918#issuecomment-596072093
X-GitHub-Login: dmeijboom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valgrind output:
```
==9387== Memcheck, a memory error detector
==9387== Copyright (C) 2002-2017, and GNU GPL'd, by Julian Seward et al.
==9387== Using Valgrind-3.15.0-608cb11914-20190413 and LibVEX; rerun with -h for copyright info
==9387== Command: /nix/store/0q9i1hfs3bbxgz0lz1qz9w0np3plj97g-user-environment/bin/pulumi-language-python
==9387== 
--9387-- Valgrind options:
--9387--    -v
--9387-- Contents of /proc/version:
--9387--   Linux version 5.5.7 (nixbld@localhost) (gcc version 9.2.0 (GCC)) #1-NixOS SMP Fri Feb 28 16:23:45 UTC 2020
--9387-- --9387-- Arch and hwcaps: AMD64, LittleEndian, amd64-cx16-lzcnt-rdtscp-sse3-ssse3-avx-avx2-bmi-f16c-rdrand
--9387-- Page sizes: currently 4096, max supported 4096--9387-- Valgrind library directory: /nix/store/wxg1mhmd90s9krd9c6gkp53i7b70jn2j-valgrind-3.15.0/lib/valgrind
--9387-- Reading syms from /nix/store/99j82inxq3imn7yicwjawnavnircgh3r-pulumi-1.12.0/bin/pulumi-language-python--9387-- Reading syms from /nix/store/dp9nhj3ng2hw3cfn0x0w867z0d3kp0i7-glibc-2.30/lib/ld-2.30.so
--9387-- Reading syms from /nix/store/wxg1mhmd90s9krd9c6gkp53i7b70jn2j-valgrind-3.15.0/lib/valgrind/memcheck-amd64-linux
--9387--    object doesn't have a dynamic symbol table
--9387-- Scheduler: using generic scheduler lock implementation.
--9387-- Reading suppressions file: /nix/store/wxg1mhmd90s9krd9c6gkp53i7b70jn2j-valgrind-3.15.0/lib/valgrind/default.supp
==9387== embedded gdbserver: reading from /run/user/1000/vgdb-pipe-from-vgdb-to-9387-by-dmeijboom-on-???
==9387== embedded gdbserver: writing to   /run/user/1000/vgdb-pipe-to-vgdb-from-9387-by-dmeijboom-on-???
==9387== embedded gdbserver: shared mem   /run/user/1000/vgdb-pipe-shared-mem-vgdb-9387-by-dmeijboom-on-???
==9387== 
==9387== TO CONTROL THIS PROCESS USING vgdb (which you probably
==9387== don't want to do, unless you know exactly what you're doing,
==9387== or are doing some strange experiment):
==9387==   /nix/store/wxg1mhmd90s9krd9c6gkp53i7b70jn2j-valgrind-3.15.0/lib/valgrind/../../bin/vgdb --pid=9387 ...command...
==9387== 
==9387== TO DEBUG THIS PROCESS USING GDB: start GDB like this
==9387==   /path/to/gdb /nix/store/0q9i1hfs3bbxgz0lz1qz9w0np3plj97g-user-environment/bin/pulumi-language-python
==9387== and then give GDB the following command
==9387==   target remote | /nix/store/wxg1mhmd90s9krd9c6gkp53i7b70jn2j-valgrind-3.15.0/lib/valgrind/../../bin/vgdb --pid=9387
==9387== --pid is optional if only one valgrind process is running
==9387== 
--9387-- REDIR: 0x401e360 (ld-linux-x86-64.so.2:strlen) redirected to 0x580bf112 (vgPlain_amd64_linux_REDIR_FOR_strlen)
--9387-- REDIR: 0x401e140 (ld-linux-x86-64.so.2:index) redirected to 0x580bf12c (vgPlain_amd64_linux_REDIR_FOR_index)
==9387== 
==9387== Process terminating with default action of signal 11 (SIGSEGV): dumping core
==9387==  Bad permissions for mapped region at address 0x400318
==9387==    at 0x4003AEB: dl_main (in /nix/store/dp9nhj3ng2hw3cfn0x0w867z0d3kp0i7-glibc-2.30/lib/ld-2.30.so)
==9387==    by 0x40185AE: _dl_sysdep_start (in /nix/store/dp9nhj3ng2hw3cfn0x0w867z0d3kp0i7-glibc-2.30/lib/ld-2.30.so)
==9387==    by 0x4001F15: _dl_start (in /nix/store/dp9nhj3ng2hw3cfn0x0w867z0d3kp0i7-glibc-2.30/lib/ld-2.30.so)
==9387==    by 0x4001097: ??? (in /nix/store/dp9nhj3ng2hw3cfn0x0w867z0d3kp0i7-glibc-2.30/lib/ld-2.30.so)
==9387== 
==9387== HEAP SUMMARY:
==9387==     in use at exit: 0 bytes in 0 blocks
==9387==   total heap usage: 0 allocs, 0 frees, 0 bytes allocated
==9387== 
==9387== All heap blocks were freed -- no leaks are possible
==9387== 
==9387== ERROR SUMMARY: 0 errors from 0 contexts (suppressed: 0 from 0)
Segmentation fault (core dumped)
```
