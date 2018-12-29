From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Palemoon 28.3.0 (from binary tarball)
Date: Sat, 29 Dec 2018 19:46:50 +0000
Message-ID: <52728.c450515616@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728#issuecomment-450515616
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested the binary? Because it doesn't work for me.

```
$ nix-build -A palemoon-bin
/nix/store/01638y9a4naccywvn05sml0l11ryd9c4-palemoon-bin-28.2.2
$ result/bin/palemoon
result/bin/palemoon: command not found
$ ldd result/bin/palemoon
  linux-vdso.so.1 (0x00007ffe98cab000)
  libpthread.so.0 => /nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libpthread.so.0 (0x00007f6b5711f000)
  libdl.so.2 => /nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libdl.so.2 (0x00007f6b56f1b000)
  libstdc++.so.6 => not found
  libm.so.6 => /nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libm.so.6 (0x00007f6b56b86000)
  libgcc_s.so.1 => /nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libgcc_s.so.1 (0x00007f6b56970000)
  libc.so.6 => /nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib/libc.so.6 (0x00007f6b565bc000)
  /lib64/ld-linux-x86-64.so.2 => /nix/store/1mnsmslnx5anjfksac6417xfzzglrwhr-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f6b5733e000)
```

I'm not sure myself how `libstdc++` could be fixed though.
