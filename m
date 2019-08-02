From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: coinomi
Date: Fri, 02 Aug 2019 17:03:47 +0000
Message-ID: <65799.c517775654@nixpkgs.nixlore.dev>
In-Reply-To: <65799@nixpkgs.nixlore.dev>
References: <65799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65799#issuecomment-517775654
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the binary needs to be linked to libstdc++.so.6, also i notice jar files, so it will need the jre at runtime.

```
$ ldd ./Coinomi
        linux-vdso.so.1 (0x00007ffdf6f82000)
        libdl.so.2 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libdl.so.2 (0x00007f7e1cd11000)
        libstdc++.so.6 => not found
        libpthread.so.0 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libpthread.so.0 (0x00007f7e1ccf0000)
        libc.so.6 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libc.so.6 (0x00007f7e1cb3a000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f7e1cd18000)
