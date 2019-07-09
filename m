From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.borgbackup fails
Date: Tue, 09 Jul 2019 08:16:24 +0000
Message-ID: <64471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64471
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build a static version of `borgbackup`, but it failed:

```
$ nix build pkgsStatic.borgbackup -f .
…
builder for '/nix/store/8xji6vq74qz05bansmk362vfqi005dgg-keyutils-1.6-x86_64-unknown-linux-musl.drv' failed with exit code 1; last 10 log lines:
  grep: /usr/lib/rpm: No such file or directory
  x86_64-unknown-linux-musl-gcc -I. -g -Wall -Werror -o keyctl.o -c keyctl.c
  x86_64-unknown-linux-musl-gcc -I. -DPKGBUILD="\"1970-01-01\"" -DPKGVERSION="\"keyutils-1.6\"" -DAPIVERSION="\"libkeyutils-1.8\"" -g -Wall -Werror -fPIC -o keyutils.os -c keyutils.c
  x86_64-unknown-linux-musl-gcc -g -Wall -Werror -fPIC  -shared -Wl,-soname,libkeyutils.so.1 -Wl,--version-script,version.lds -o libkeyutils.so.1.8 keyutils.os
  /nix/store/b2zlnsp56ccrq2y0ybgwlm3m2ils7xhj-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/zyrpxbdzmqpi2yvxypxkwsp5d2z3g05j-x86_64-unknown-linux-musl-stage-final-gcc-debug-7.4.0/lib/gcc/x86_64-unknown-linux-musl/7.4.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
  /nix/store/b2zlnsp56ccrq2y0ybgwlm3m2ils7xhj-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/zyrpxbdzmqpi2yvxypxkwsp5d2z3g05j-x86_64-unknown-linux-musl-stage-final-gcc-debug-7.4.0/lib/gcc/x86_64-unknown-linux-musl/7.4.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
  /nix/store/b2zlnsp56ccrq2y0ybgwlm3m2ils7xhj-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: final link failed: nonrepresentable section on output
  collect2: error: ld returned 1 exit status
  make: *** [Makefile:138: libkeyutils.so.1.8] Error 1
  builder for '/nix/store/8xji6vq74qz05bansmk362vfqi005dgg-keyutils-1.6-x86_64-unknown-linux-musl.drv' failed with exit code 2
cannot build derivation '/nix/store/1amll33h5m5c1w5lvd08iz3rjilzkfq1-libkrb5-1.17-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p0lqychn6d30nh4kfd0i77xi984m6nqx-openssh-7.9p1-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/28fcvpfy6db21vcw3sckn2pw7rb8b75w-borgbackup-1.1.10-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
```

This is with `nixpkgs` revision 6cc7e33ac8ac7b255bd621e8fbfb29c1fd49966e

It is not super important to me, so if reports about a random package not building statically are not helpful at this point, feel free to just close this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64471
