From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries are not stripped
Date: Sat, 07 Jan 2017 01:45:57 +0000
Message-ID: <21667.c271053692@nixpkgs.nixlore.dev>
In-Reply-To: <21667@nixpkgs.nixlore.dev>
References: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-271053692
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, no, those binaries are not stripped. Using ```hello``` as the example again.

```shell
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p binutils file hello

cp -L $(which hello) .
chmod 755 hello
du -h hello
file hello
strip hello
du -h hello
file hello
```

And this is the output:

``` shell
32K     hello
hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
24K     hello
hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, stripped
```

Seems to be the case with all the binaries - not just hello.

I just looked at ```syncthing``` as an example and manually stripping it makes it drop from 89MB to 80MB. Looks like there are some closure size savings here!
