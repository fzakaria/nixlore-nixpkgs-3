From: "01mf02" <01mf02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dmtcp is broken
Date: Tue, 19 Sep 2017 11:07:56 +0000
Message-ID: <29565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29565
X-GitHub-Login: 01mf02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running dmtcp_launch with any command tested yields an error like the following:

~~~
[michi@nixos:~]$ dmtcp_launch ls   
*** buffer overflow detected ***: dmtcp_launch terminated
======= Backtrace: =========
/nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc.so.6(+0x711e6)[0x7f25faef91e6]
/nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc.so.6(__fortify_fail+0x37)[0x7f25faf80f47]
/nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc.so.6(+0xf70b0)[0x7f25faf7f0b0]
/nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc.so.6(+0xf6619)[0x7f25faf7e619]
/nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc.so.6(_IO_default_xsputn+0xab)[0x7f25faefd1bb]
/nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc.so.6(_IO_vfprintf+0xfe)[0x7f25faecf9be]
/nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc.so.6(__vsprintf_chk+0x8c)[0x7f25faf7e6ac]
/nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc.so.6(__sprintf_chk+0x7d)[0x7f25faf7e5fd]
dmtcp_launch[0x419826]
dmtcp_launch[0x4056ae]
/nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc.so.6(__libc_start_main+0xf0)[0x7f25faea8560]
dmtcp_launch[0x40723a]
======= Memory map: ========
00400000-0044b000 r-xp 00000000 08:01 1492747                            /nix/store/0l4k438q7irf6g3hqi2459hs92qvdlng-dmtcp-2.5.1/bin/dmtcp_launch
0064b000-0064c000 r--p 0004b000 08:01 1492747                            /nix/store/0l4k438q7irf6g3hqi2459hs92qvdlng-dmtcp-2.5.1/bin/dmtcp_launch
0064c000-0064d000 rw-p 0004c000 08:01 1492747                            /nix/store/0l4k438q7irf6g3hqi2459hs92qvdlng-dmtcp-2.5.1/bin/dmtcp_launch
02341000-02373000 rw-p 00000000 00:00 0                                  [heap]
7f25fae88000-7f25fb01e000 r-xp 00000000 08:01 1226215                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc-2.25.so
7f25fb01e000-7f25fb21d000 ---p 00196000 08:01 1226215                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc-2.25.so
7f25fb21d000-7f25fb221000 r--p 00195000 08:01 1226215                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc-2.25.so
7f25fb221000-7f25fb223000 rw-p 00199000 08:01 1226215                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libc-2.25.so
7f25fb223000-7f25fb227000 rw-p 00000000 00:00 0 
7f25fb227000-7f25fb23d000 r-xp 00000000 08:01 1226229                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libgcc_s.so.1
7f25fb23d000-7f25fb43c000 ---p 00016000 08:01 1226229                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libgcc_s.so.1
7f25fb43c000-7f25fb43d000 rw-p 00015000 08:01 1226229                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libgcc_s.so.1
7f25fb43d000-7f25fb54e000 r-xp 00000000 08:01 1226230                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libm-2.25.so
7f25fb54e000-7f25fb74e000 ---p 00111000 08:01 1226230                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libm-2.25.so
7f25fb74e000-7f25fb74f000 r--p 00111000 08:01 1226230                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libm-2.25.so
7f25fb74f000-7f25fb750000 rw-p 00112000 08:01 1226230                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libm-2.25.so
7f25fb750000-7f25fb8bf000 r-xp 00000000 08:01 446027                     /nix/store/6vwrs6621xmlgcck8lyas3kv3plqn6gl-gcc-6.4.0-lib/lib/libstdc++.so.6.0.22
7f25fb8bf000-7f25fbabe000 ---p 0016f000 08:01 446027                     /nix/store/6vwrs6621xmlgcck8lyas3kv3plqn6gl-gcc-6.4.0-lib/lib/libstdc++.so.6.0.22
7f25fbabe000-7f25fbaca000 r--p 0016e000 08:01 446027                     /nix/store/6vwrs6621xmlgcck8lyas3kv3plqn6gl-gcc-6.4.0-lib/lib/libstdc++.so.6.0.22
7f25fbaca000-7f25fbacb000 rw-p 0017a000 08:01 446027                     /nix/store/6vwrs6621xmlgcck8lyas3kv3plqn6gl-gcc-6.4.0-lib/lib/libstdc++.so.6.0.22
7f25fbacb000-7f25fbace000 rw-p 00000000 00:00 0 
7f25fbace000-7f25fbad5000 r-xp 00000000 08:01 1226270                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/librt-2.25.so
7f25fbad5000-7f25fbcd4000 ---p 00007000 08:01 1226270                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/librt-2.25.so
7f25fbcd4000-7f25fbcd5000 r--p 00006000 08:01 1226270                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/librt-2.25.so
7f25fbcd5000-7f25fbcd6000 rw-p 00007000 08:01 1226270                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/librt-2.25.so
7f25fbcd6000-7f25fbcef000 r-xp 00000000 08:01 1226263                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libpthread-2.25.so
7f25fbcef000-7f25fbeee000 ---p 00019000 08:01 1226263                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libpthread-2.25.so
7f25fbeee000-7f25fbeef000 r--p 00018000 08:01 1226263                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libpthread-2.25.so
7f25fbeef000-7f25fbef0000 rw-p 00019000 08:01 1226263                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libpthread-2.25.so
7f25fbef0000-7f25fbef4000 rw-p 00000000 00:00 0 
7f25fbef4000-7f25fbef7000 r-xp 00000000 08:01 1226225                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libdl-2.25.so
7f25fbef7000-7f25fc0f6000 ---p 00003000 08:01 1226225                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libdl-2.25.so
7f25fc0f6000-7f25fc0f7000 r--p 00002000 08:01 1226225                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libdl-2.25.so
7f25fc0f7000-7f25fc0f8000 rw-p 00003000 08:01 1226225                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/libdl-2.25.so
7f25fc0f8000-7f25fc11b000 r-xp 00000000 08:01 1226206                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/ld-2.25.so
7f25fc2d0000-7f25fc2d1000 rw-p 00000000 00:00 0 
7f25fc2d1000-7f25fc306000 r--s 00000000 00:12 14289                      /run/nscd/dbSQHrJ7 (deleted)
7f25fc306000-7f25fc31b000 rw-p 00000000 00:00 0 
7f25fc31b000-7f25fc31c000 r--p 00023000 08:01 1226206                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/ld-2.25.so
7f25fc31c000-7f25fc31d000 rw-p 00024000 08:01 1226206                    /nix/store/smnfi5zlnjh75n0iny4am65m0vkgkwn2-glibc-2.25-49/lib/ld-2.25.so
7f25fc31d000-7f25fc31e000 rw-p 00000000 00:00 0 
7ffd6ce4d000-7ffd6ce6f000 rw-p 00000000 00:00 0                          [stack]
7ffd6cfbd000-7ffd6cfbf000 r--p 00000000 00:00 0                          [vvar]
7ffd6cfbf000-7ffd6cfc1000 r-xp 00000000 00:00 0                          [vdso]
ffffffffff600000-ffffffffff601000 r-xp 00000000 00:00 0                  [vsyscall]
Aborted
~~~

This may or may not be related to the following warning:

~~~
[michi@nixos:~]$ dmtcp_coordinator 
[1256] WARNING at dmtcp_coordinator.cpp:1295 in calcLocalAddr; REASON='JWARNING(false) failed'
     "Failed to find coordinator IP address.  DMTCP may fail." = Failed to find coordinator IP address.  DMTCP may fail.
     hostname = nixos
~~~

I also noticed that on the 17.09 branch, there are two commits mentioning dmtcp/default.nix, namely 89481b70eae9776cd3efa1e9228a040041123c61 and 460df30bd8f078c928c18e7cfc7a0edec77ba93c, related to BINUTILS that are not present in the master branch. However, one seems to be a revert of the other, so I'm not sure whether that has any impact.

### Steps to reproduce

* Install dmtcp.
* `dmtcp_launch ls`

/cc @globin @Mic92 because you did the last two commits on dmtcp

## Technical details

* System: NixOS 17.09beta673.670b4e29ad (Hummingbird)
* Nix version: 1.11.14
* Nixpkgs version: 17.09beta673.670b4e29ad
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29565
