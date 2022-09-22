From: "sash-kan" <sash-kan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Thu, 22 Sep 2022 15:59:30 +0000
Message-ID: <82131.c1255233870@nixpkgs.nixlore.dev>
In-Reply-To: <82131@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#issuecomment-1255233870
X-GitHub-Login: sash-kan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried to build "hello" from this branch: https://github.com/Ericson2314/nixpkgs/tree/bsd-cross
and got an error from bmake:
```
$ nix-build . -A pkgsCross.x86_64-freebsd.hello
...
make[1]: "/nix/store/j4z7lyxrn29lzibfykg24d2plfwq1nfg-bmake-freebsd-13.0.0/share/mk/src.libnames.mk" line 701: /build/libc-freebsd-filtered-src/lib/msun: Missing or incorrect value for LIBMDIR in src.libnames.mk: lib/msun
make: "/build/libc-freebsd-filtered-src/lib/libc/Makefile" line 197: warning: "make MK_MAKE_CHECK_USE_SANDBOX=yes -B -C ../../lib/msun -V ARCH_SUBDIR" returned non-zero status
make: make: don't know how to make asctime.c. Stop
make: stopped in /build/libc-freebsd-filtered-src/lib/libc
error: builder for '/nix/store/w5z1a58lcd23miyjw5z7lrg6phplrp88-libc-x86_64-unknown-freebsd-13.0.0.drv' failed with exit code 2;
```
