From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can a binary that link to hard-code path libraries be wrap/patch to make it able to run?
Date: Wed, 30 Aug 2017 13:30:22 +0000
Message-ID: <28745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28745
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I try to run StarcraftII [headless client](https://github.com/Blizzard/s2client-proto/blob/master/README.md#linux-packages) and get following error,

    $ file SC2_x64 
    SC2_x64: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, BuildID[sha1]=cb1cea9acb95b0c53e7a3cf18181fe5f7ff0e735, stripped

    $ ldd SC2_x64 
    /run/current-system/sw/bin/ldd: line 117: ./SC2_x64: No such file or directory

    $ ./SC2_x64 
    bash: ./SC2_x64: No such file or directory

I am able to run it in `ubuntu` docker and get the `ldd` output

    # ldd /StarCraftII/Versions/Base55958/SC2_x64 
    linux-vdso.so.1 =>  (0x00007ffc15d83000)
    libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x00007fda84831000)
    libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007fda84614000)
    libstdc++.so.6 => /usr/lib/x86_64-linux-gnu/libstdc++.so.6 (0x00007fda84292000)
    libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007fda83f89000)
    libgcc_s.so.1 => /lib/x86_64-linux-gnu/libgcc_s.so.1 (0x00007fda83d73000)
    libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007fda839a9000)
    /lib64/ld-linux-x86-64.so.2 (0x00007fda84a35000)


I think the problem is cause by some `hard-code` libraries path.

    /lib64/ld-linux-x86-64.so.2 (0x00007fda84a35000)

Is there any not-so-hard way to fix this by warp or patch the binary?

---

I try override `LD_LIBRARY_PATH` and still failed.

    $ ldd `which sh`
        linux-vdso.so.1 (0x00007fff9af4b000)
        libreadline.so.7 => /nix/store/6njwnjnfb3kfpms38c28asb523zg9d63-readline-7.0p0/lib/libreadline.so.7 (0x00007f397f162000)
        libhistory.so.7 => /nix/store/6njwnjnfb3kfpms38c28asb523zg9d63-readline-7.0p0/lib/libhistory.so.7 (0x00007f397ef58000)
        libncursesw.so.6 => /nix/store/dxdapmpfvk4hz03rqy11szlizygjh1fp-ncurses-6.0/lib/libncursesw.so.6 (0x00007f397eced000)
        libdl.so.2 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libdl.so.2 (0x00007f397eae9000)
        libc.so.6 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libc.so.6 (0x00007f397e74c000)
        /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/ld-linux-x86-64.so.2 (0x00007f397f3ae000)

    $ LD_LIBRARY_PATH="/nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/" ./SC2_x64 
    bash: ./SC2_x64: No such file or directory

    $ LD_LIBRARY_PATH="/nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/" ldd ./SC2_x64 
    /run/current-system/sw/bin/ldd: line 117: ./SC2_x64: No such file or directory

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28745
