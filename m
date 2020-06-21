From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure has a hidden dependency on ssh
Date: Sun, 21 Jun 2020 03:37:46 +0000
Message-ID: <26973.c647074380@nixpkgs.nixlore.dev>
In-Reply-To: <26973@nixpkgs.nixlore.dev>
References: <26973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26973#issuecomment-647074380
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still an issue?

The output looks different:
```
[davidak@gaming:~]$ nix-shell --pure -p nix --run 'NIX_REMOTE=daemon nix-copy-closure localhost /nix/store/derpderp'
these paths will be fetched (0.15 MiB download, 0.74 MiB unpacked):
  /nix/store/22lm9jbc6m8za9030k2p4k52l5pa0m3i-nix-2.3.6-dev
  /nix/store/38dq3mnjmxk7c9gpsjayir0ccg7fvpyg-boehm-gc-8.0.4-dev
  /nix/store/wqfv04xz2rpl2326ijghn1f2qgiyplb4-bash-interactive-4.4-p23-dev
copying path '/nix/store/wqfv04xz2rpl2326ijghn1f2qgiyplb4-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/38dq3mnjmxk7c9gpsjayir0ccg7fvpyg-boehm-gc-8.0.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/22lm9jbc6m8za9030k2p4k52l5pa0m3i-nix-2.3.6-dev' from 'https://cache.nixos.org'...
error: path '/nix/store/derpderp' is not in the Nix store
```

And _nix-copy-closure_ is no longer a perl script.

```
[davidak@gaming:~]$ file /nix/store/csrmkvlyfikij2h0kdqsgbkmqlsjspwg-nix-2.3.6/bin/nix-copy-closure
/nix/store/csrmkvlyfikij2h0kdqsgbkmqlsjspwg-nix-2.3.6/bin/nix-copy-closure: symbolic link to nix

[davidak@gaming:~]$ ll /nix/store/csrmkvlyfikij2h0kdqsgbkmqlsjspwg-nix-2.3.6/bin/
total 1776
-r-xr-xr-x 1 root root 1816736 Jan  1  1970 nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-build -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-channel -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-collect-garbage -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-copy-closure -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-daemon -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-env -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-hash -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-instantiate -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-prefetch-url -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-shell -> nix
lrwxrwxrwx 1 root root       3 Jan  1  1970 nix-store -> nix

[davidak@gaming:~]$ file /nix/store/csrmkvlyfikij2h0kdqsgbkmqlsjspwg-nix-2.3.6/bin/nix
/nix/store/csrmkvlyfikij2h0kdqsgbkmqlsjspwg-nix-2.3.6/bin/nix: ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, BuildID[sha1]=c4d6609a3510b047c9ef08fcd9c330d5f29f257b, not stripped
```
