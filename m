From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Sun, 19 Dec 2021 21:56:51 +0000
Message-ID: <21751.c997468343@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-997468343
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no wrapper for the prefixed gcc here, just for the unprefixed one:

```
$ ls /nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0/bin
as  c++  cc  cpp  g++  gcc  ld  ld.bfd  ld.gold  strip

[nix-shell:~/nixpkgs]$ ls /nix/store/iyssx2arl8bc40pjimyfxyknj06swjdx-gcc-10.3.0/bin
c++  cpp  g++  gcc  gcc-ar  gcc-nm  gcc-ranlib  gcov  gcov-dump  gcov-tool  lto-dump  x86_64-unknown-linux-gnu-c++  x86_64-unknown-linux-gnu-g++  x86_64-unknown-linux-gnu-gcc  x86_64-unknown-linux-gnu-gcc-10.3.0  x86_64-unknown-linux-gnu-gcc-ar  x86_64-unknown-linux-gnu-gcc-nm  x86_64-unknown-linux-gnu-gcc-ranlib
```

On x86_64 this doesn't matter because the macro searches for the wrong prefix (`x86_64-pc-linux-gnu` instead of `x86_64-unknown-linux-gnu`) and then tries the unprefixed version, but on aarch64 the macro finds the unwrapped prefixed compiler on the first try.
