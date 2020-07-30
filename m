From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Thu, 30 Jul 2020 20:37:58 +0000
Message-ID: <84043.c666680554@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-666680554
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually getting the exact same error with Ubuntu 18.04 when using `haskell-language-server`:

```
  Unexpected usage error
  /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libpthread.so: symbol __write_nocancel
  version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
```

Except instead of pointing to a `libc` in the nix store, it points to the one installed by Ubuntu:

```
$ ldd $(nix-build nixpkgs.nix -A glibc)/lib/libpthread-2.31.so
	linux-vdso.so.1 (0x00007ffca0dec000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f3ae3cee000)
	/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00007f3ae40df000)
```

Sadly, running the `haskell-language-server-wrapper` from that shell doesn't fix the error.

This sadly means that it not only happens to people running 19.09, but also people running other Linux OSes.
