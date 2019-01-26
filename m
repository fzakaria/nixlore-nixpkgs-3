From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Sat, 26 Jan 2019 00:06:50 +0000
Message-ID: <54278.c457776954@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-457776954
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen the same segmentation fault on other pixbuf-using software running on an 18.09 system using unstable-built software.

This is because pixbuf 2.38 tries to use a 2.36 library.

Just before segfault in dbeaver,

```
24047 32148 openat(AT_FDCWD, "/nix/store/2csk60d9iy25r84hlz2kdbzlxq4a706b-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-bmp.so", O_RDONLY) = 31
```

Just before segfault in (unreleased) netsurf update

```
3931 32313 openat(AT_FDCWD, "/nix/store/2csk60d9iy25r84hlz2kdbzlxq4a706b-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so", O_RDONLY|O_CLOEXEC) = 5 
```

Looks like the same class of bug than #24256.
