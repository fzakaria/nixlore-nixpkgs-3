From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Sat, 30 Apr 2016 20:51:07 +0000
Message-ID: <14664.c215994036@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-215994036
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after all those fixes, when building gcc-<cross>-stage-final, I get:
```
/nix/store/5ns97xnqdscj0azkdsd4i7bpjp3k3kgr-binutils-2.26-armv7a-hardfloat-linux-gnueabi/bin/armv7a-hardfloat-linux-gnueabi-ld: skipping incompatible /nix/store/nfy3fz9q5zsppqp4kxdmmcw3aaq4raxc-glibc-2.23-armv7a-hardfloat-linux-gnueabi/lib/libc_nonshared.a when searching for /nix/store/nfy3fz9q5zsppqp4kxdmmcw3aaq4raxc-glibc-2.23-armv7a-hardfloat-linux-gnueabi/lib/libc_nonshared.a
/nix/store/5ns97xnqdscj0azkdsd4i7bpjp3k3kgr-binutils-2.26-armv7a-hardfloat-linux-gnueabi/bin/armv7a-hardfloat-linux-gnueabi-ld: cannot find /nix/store/nfy3fz9q5zsppqp4kxdmmcw3aaq4raxc-glibc-2.23-armv7a-hardfloat-linux-gnueabi/lib/libc_nonshared.a
collect2: error: ld returned 1 exit status
Makefile:947: recipe for target 'libgcc_s.so' failed
```
This error comes after the ultimate link step that is huge (31k chars), `./gcc/xgcc`. The problem library is in the `${libcCross.out}` path passed to the linker via `-Wl,-L`. How is this cross-target libc path not appropriate for gcc-cross? I really don't get what I'm missing.
