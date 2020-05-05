From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.gorm: 1.2.24 -> 1.2.26
Date: Tue, 05 May 2020 13:56:57 +0000
Message-ID: <86931.c624071279@nixpkgs.nixlore.dev>
In-Reply-To: <86931@nixpkgs.nixlore.dev>
References: <86931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86931#issuecomment-624071279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coredumps on start:

```
Program received signal SIGSEGV, Segmentation fault.
0x00007ffff658799a in __strcmp_avx2 () from /nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/libc.so.6
(gdb) bt
#0  0x00007ffff658799a in __strcmp_avx2 () from /nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/libc.so.6
#1  0x00007ffff678bc55 in sel_isEqual () from /nix/store/63bk1wfh9avw0wazrdkb9aq5j08rqmlf-libobjc2-2.0/lib/libobjc.so.4.6
#2  0x00007ffff6786c95 in get_method_description () from /nix/store/63bk1wfh9avw0wazrdkb9aq5j08rqmlf-libobjc2-2.0/lib/libobjc.so.4.6
#3  0x00007ffff6786c06 in protocol_getMethodDescription () from /nix/store/63bk1wfh9avw0wazrdkb9aq5j08rqmlf-libobjc2-2.0/lib/libobjc.so.4.6
#4  0x00007ffff6c0f06d in GSProtocolGetMethodDescriptionRecursive () from /nix/store/bnxl5c4x0i21lcblwnd83jv03wlzhc3q-gnustep-base-1.26.0/lib/libgnustep-base.so.1.26
#5  0x00007ffff6afe5fb in -[NSDistantObject methodSignatureForSelector:] () from /nix/store/bnxl5c4x0i21lcblwnd83jv03wlzhc3q-gnustep-base-1.26.0/lib/libgnustep-base.so.1.26
#6  0x00007ffff6c0cdcb in GSFFIInvocationCallback () from /nix/store/bnxl5c4x0i21lcblwnd83jv03wlzhc3q-gnustep-base-1.26.0/lib/libgnustep-base.so.1.26
#7  0x00007ffff3eac7a3 in ffi_closure_unix64_inner () from /nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3/lib/libffi.so.7
#8  0x00007ffff3eacc50 in ffi_closure_unix64 () from /nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3/lib/libffi.so.7
#9  0x00007ffff6b00683 in -[NSDistributedNotificationCenter addObserver:selector:name:object:suspensionBehavior:] () from /nix/store/bnxl5c4x0i21lcblwnd83jv03wlzhc3q-gnustep-base-1.26.0/lib/libgnustep-base.so.1.26
#10 0x00007ffff6b003a5 in -[NSDistributedNotificationCenter addObserver:selector:name:object:] () from /nix/store/bnxl5c4x0i21lcblwnd83jv03wlzhc3q-gnustep-base-1.26.0/lib/libgnustep-base.so.1.26
#11 0x0000000000407759 in -[Gorm init] ()
#12 0x00007ffff7478eeb in +[NSApplication sharedApplication] () from /nix/store/5919zaxgg44kxp39hi7nycy3kvmimx8y-gnustep-gui-0.27.0/lib/libgnustep-gui.so.0.27
#13 0x00007ffff745e2cf in NSApplicationMain () from /nix/store/5919zaxgg44kxp39hi7nycy3kvmimx8y-gnustep-gui-0.27.0/lib/libgnustep-gui.so.0.27
#14 0x00007ffff6459d8b in __libc_start_main () from /nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/libc.so.6
#15 0x000000000040714a in _start ()
```

However the old version crashes too.
