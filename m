From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig crashes with segmentation fault
Date: Fri, 23 Nov 2018 02:06:59 +0000
Message-ID: <32485.c441143553@nixpkgs.nixlore.dev>
In-Reply-To: <32485@nixpkgs.nixlore.dev>
References: <32485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32485#issuecomment-441143553
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> was this still an issue with later versions?

Yes, 0.20.0 fails for me, on 18.03, though I have some more details now:

## Without `sysdig-probe` kernel module loaded
```
# sysdig
free(): invalid next size (normal)
Aborted (core dumped)
```
gdb:
```
free(): invalid next size (normal)

Program received signal SIGABRT, Aborted.
0x00007ffff570f264 in raise () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
(gdb) bt
#0  0x00007ffff570f264 in raise () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
#1  0x00007ffff5710665 in abort () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
#2  0x00007ffff57508c4 in __libc_message () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
#3  0x00007ffff57567fa in malloc_printerr () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
#4  0x00007ffff5757714 in _int_free () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
#5  0x00000000005b8a7b in scap_free_userlist ()
#6  0x00000000005af1f7 in scap_close ()
#7  0x00000000005b04b2 in scap_open_live_int ()
#8  0x000000000054fd61 in sinsp::open(unsigned int) ()
#9  0x000000000055029d in sinsp::open(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >) ()
#10 0x0000000000470686 in sysdig_init(int, char**) ()
#11 0x0000000000454fd9 in main ()
```
## With `sysdig-probe` kernel module loaded

After I `modprobe sysdig-probe`, I get:
```
]# sysdig
Segmentation fault (core dumped)
```
gdb:
```
Program received signal SIGSEGV, Segmentation fault.
0x00007ffff575954a in _int_malloc () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
(gdb) bt
#0  0x00007ffff575954a in _int_malloc () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
#1  0x00007ffff575b333 in malloc () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
#2  0x00007ffff5796315 in __alloc_dir () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
#3  0x00007ffff5796413 in opendir_tail () from /nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/libc.so.6
#4  0x00000000005b6913 in scap_proc_scan_proc_dir ()
#5  0x00000000005b0397 in scap_open_live_int ()
#6  0x000000000054fd61 in sinsp::open(unsigned int) ()
#7  0x000000000055029d in sinsp::open(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >) ()
#8  0x0000000000470686 in sysdig_init(int, char**) ()
#9  0x0000000000454fd9 in main ()
```
