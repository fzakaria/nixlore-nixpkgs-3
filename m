From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can a binary that link to hard-code path libraries be wrap/patch to make it able to run?
Date: Thu, 31 Aug 2017 06:40:58 +0000
Message-ID: <28745.c326204742@nixpkgs.nixlore.dev>
In-Reply-To: <28745@nixpkgs.nixlore.dev>
References: <28745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28745#issuecomment-326204742
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost there, `ld-linux-x86-64.so.2` seem promising but I have no idea about this `.build.info` file.

    $ ls -al
    total 107824
    drwxrwx--- 1 wizzup users      104 Aug 31 13:24 .
    drwxrwx--- 1 wizzup users       18 Aug  9 01:33 ..
    lrwxrwxrwx 1 wizzup users       79 Aug 31 13:05 ld-linux-x86-64.so.2 -> /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/ld-linux-x86-64.so.2
    lrwxrwxrwx 1 wizzup users       76 Aug 31 13:24 libstdc++.so.6 -> /nix/store/ncvznvhzbf226s5lqpv2a0345ba5f5hy-gcc-5.4.0-lib/lib/libstdc++.so.6
    -rwxrwx--x 1 wizzup users 55200536 Aug  9 01:34 SC2_x64
    -rwxr-x--x 1 wizzup users 55200536 Aug 31 12:53 SC2_x64.bak

    $ echo $LD_LIBRARY_PATH 
    /run/opengl-driver/lib:/run/opengl-driver-32/lib

    $ LD_LIBRARY_PATH=. ./ld-linux-x86-64.so.2 ./SC2_x64
    Version: B55958 (SC2.3.16)
    Build: Jul 31 2017 13:19:41
    Command Line: '"./ld-linux-x86-64.so.2" ./SC2_x64'
    Starting up...
    Startup Phase 1 complete
    Fatal Error:
    Failed to find .build.info file at path: /nix/store/.build.info
    Terminating...
    Terminated

I randomly pick `ld-linux-x86-64.so.2 ` and `libstdc++.so.6` from `find /nix/store | grep`.

What should be a correct way to get to active libraries path from nix expression?

I think I should start `nix-shell` with correct `LD_LIBRARY_PATH` but have no idea how to write the `shell.nix`.

---

Haven't try `patchelf` for the same reason.
