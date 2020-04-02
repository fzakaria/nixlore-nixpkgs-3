From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Thu, 02 Apr 2020 00:04:45 +0000
Message-ID: <84043.c607548485@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-607548485
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was at `05f0934825c` (see nix-info above).

However, I've just discovered something interesting. When I run the `repro.nix` above, I get the same results as @Infinisil (libc.so.6 resolves to glibc-2.30). However, when I run `ldd` in a regular interactive shell on exactly the same file, from the same store path, I get a different result (libc.so.6 resolves to glibc-2.27). I unset `LD_LIBRARY_PATH` and that didn't make a difference. I assume it's because:

```shellsession
$ readlink -f $(which ldd)
/nix/store/hblpx8x5w88igmwa4ydnsnb65s363lji-glibc-2.27-bin/bin/ldd
```

This is because `ldd` is coming from my system environment (ie nixos-19.09) rather than from my profile. However, this works:

```shellsession
$ nix-shell -p glibc
$$ which ldd
/nix/store/c2lx3lsqp0y5kwvwkqma8iihc7xjj1m8-glibc-2.30-bin/bin/ldd
$$ ldd /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libpthread-2.30.so 
  linux-vdso.so.1 (0x00007fffedbd8000)
  libc.so.6 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libc.so.6 (0x00007f9344423000)
  /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f9344605000)
```

Even so, I'm surprised that the path to libc6 isn't enforced by libpthread-2.30.so. In particular,

```shellsession
patchelf --print-rpath /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libpthread-2.30.so
(empty output)
```

So there is no rpath. This is confirmed by running `readelf -d`. Is this normal for `glibc` libs?
