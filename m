From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Mon, 17 Feb 2020 18:39:45 +0000
Message-ID: <79548.c587116337@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-587116337
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out this issue is not in `pysam` but `samtools` instead, but possibly related with the test files included in [`pysam_data`](https://github.com/pysam-developers/pysam/tree/master/tests/pysam_data).

Running the failing commands on the test under `gdb` results in:
```
(gdb) run
Starting program: /nix/store/8y3m8rd75si8hz2m4cx3g82l9h10qkja-samtools-1.10/bin/samtools import ex1.fa.fai ex1.sam.gz ex1.bam
/nix/store/vrnxw026hiy8jvdpaaix47x528bkzksk-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/8g1v3sf0xvf044sz1b4kcrg1i86z9bh7-glibc-2.30/lib/libthread_db.so.1".

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff7ca13c1 in __strlen_avx2 () from /nix/store/8g1v3sf0xvf044sz1b4kcrg1i86z9bh7-glibc-2.30/lib/libc.so.6
(gdb) bt
#0  0x00007ffff7ca13c1 in __strlen_avx2 () from /nix/store/8g1v3sf0xvf044sz1b4kcrg1i86z9bh7-glibc-2.30/lib/libc.so.6
#1  0x00007ffff7f531a1 in stringify_argv () from /nix/store/36s9s0b5vfky4w9jvxi527bjilf257zf-htslib-1.10.2/lib/libhts.so.3
#2  0x00000000004110b4 in main_samview ()
#3  0x0000000000411dab in main_import ()
#4  0x00007ffff7b6ed8b in __libc_start_main () from /nix/store/8g1v3sf0xvf044sz1b4kcrg1i86z9bh7-glibc-2.30/lib/libc.so.6
#5  0x0000000000407b0a in _start ()
```

Tagging @mimame for help on this one.
