From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcsh seems to hang in `iconv_open`
Date: Wed, 22 Jun 2016 17:44:50 +0000
Message-ID: <16424.c227821912@nixpkgs.nixlore.dev>
In-Reply-To: <16424@nixpkgs.nixlore.dev>
References: <16424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16424#issuecomment-227821912
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, that is bizarre:
```
Program received signal SIGINT, Interrupt.
0x000000000043db14 in calloc ()
(gdb) bt
#0  0x000000000043db14 in calloc ()
#1  0x00007ffff763dacf in __wcsmbs_load_conv () from /nix/store/dakzb4d5db59kkpghry6czgszlwl2spp-glibc-2.23/lib/libc.so.6
#2  0x00007ffff7632a94 in mbrtowc () from /nix/store/dakzb4d5db59kkpghry6czgszlwl2spp-glibc-2.23/lib/libc.so.6
#3  0x00007ffff75cd49c in mbtowc () from /nix/store/dakzb4d5db59kkpghry6czgszlwl2spp-glibc-2.23/lib/libc.so.6
#4  0x00000000004447d8 in ?? ()
#5  0x0000000000444851 in ?? ()
#6  0x00000000004448c2 in ?? ()
#7  0x0000000000444c3f in ?? ()
#8  0x0000000000403bf7 in ?? ()
#9  0x00007ffff75b7770 in __libc_start_main () from /nix/store/dakzb4d5db59kkpghry6czgszlwl2spp-glibc-2.23/lib/libc.so.6
#10 0x00000000004053b9 in ?? ()

(gdb) x/20i calloc
   0x43db10 <calloc>:   imul   %rsi,%rdi
=> 0x43db14 <calloc+4>: mov    $0x1,%esi
   0x43db19 <calloc+9>: jmp    0x43db10 <calloc>
(gdb) info sym calloc
calloc in section .text of /nix/store/njg4a7j5ir9vj50jdr0kmmqks3p96fvp-tcsh-6.18.01/bin/tcsh
```
So tcsh defines it's own version of `calloc`, which is compiled into an infinite loop (looks like that is due to GCC optimizing: https://gcc.gnu.org/ml/gcc-help/2015-03/msg00093.html), which gets used by glibc for some reason...
