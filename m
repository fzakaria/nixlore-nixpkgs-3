From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating plan9port
Date: Tue, 25 Sep 2018 03:00:05 +0000
Message-ID: <47067.c424191797@nixpkgs.nixlore.dev>
In-Reply-To: <47067@nixpkgs.nixlore.dev>
References: <47067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47067#issuecomment-424191797
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KoviRobi 

I got quite a bit further with the commit I pushed, but ultimately it still fails:

```
>>> cd /tmp/nix-build-plan9port-2018-09-20.drv-0/plan9port-a82a8b6/src/cmd/rio; mk all
9l -o o.rio client.o color.o cursor.o error.o event.o grab.o key.o main.o manage.o menu.o rio.o -L/nix/store/9xp35nsxrf959vnv2lf170xhfxn951b6-libXt-1.1.5-dev/include/lib/ -lXext -lX11
/usr/bin/x86_64-linux-gnu-ld: cannot find -lXext
/usr/bin/x86_64-linux-gnu-ld: cannot find -lX11
collect2: error: ld returned 1 exit status
mk: 9l -o o.rio ...  : exit status=exit(1)
mk: for i in ...  : exit status=exit(1)
mk: for i in ...  : exit status=exit(1)
```

What helped was adding more of the libs to `LOCAL.config`, but, seems like that isn't being used in the above link command.

As for gcc, I think that may just be a funny way it is reporting both gcc and OS together, since I have:

```
[nix-shell:acme]$ gcc --version
gcc (GCC) 7.3.0
Copyright (C) 2017 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

[nix-shell:acme]$ which gcc
/nix/store/iw94llkj05wgaz268mlzvgx8jkbi1ss0-gcc-wrapper-7.3.0/bin/gcc
```

Also, may have found another issue that may warrant opening a separate issue to track if you can confirm; I can't seem to get `ssam` to work at all; always get this error:

```
$ echo "foo" | 9 ssam 's/foo/bar/'
rc (/nix/store/7wq4afwhl5fd8ghfigv8qxsbd5widhpv-plan9port-2016-04-18/plan9/bin/rc): null list in concatenation
```
