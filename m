From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can a binary that link to hard-code path libraries be wrap/patch to make it able to run?
Date: Fri, 15 Sep 2017 07:31:25 +0000
Message-ID: <28745.c329705034@nixpkgs.nixlore.dev>
In-Reply-To: <28745@nixpkgs.nixlore.dev>
References: <28745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28745#issuecomment-329705034
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I solved the problem by using the same libraries from the [starcraft 2 client api](https://github.com/Blizzard/s2client-api) which configured by cmake.

    $ ldd ./all_tests 
        linux-vdso.so.1 (0x00007ffd2ef7e000)
        libpthread.so.0 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libpthread.so.0 (0x00007fe4f24f7000)
        libdl.so.2 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libdl.so.2 (0x00007fe4f22f3000)
        libstdc++.so.6 => /nix/store/vzbrk9ic04h3243rk8ymckb611pkjkkd-gcc-5.4.0-lib/lib/libstdc++.so.6 (0x00007fe4f1f7b000)
        libm.so.6 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libm.so.6 (0x00007fe4f1c69000)
        libgcc_s.so.1 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libgcc_s.so.1 (0x00007fe4f1a53000)
        libc.so.6 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libc.so.6 (0x00007fe4f16b6000)
        /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/ld-linux-x86-64.so.2 (0x00007fe4f2715000)
