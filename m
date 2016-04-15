From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Fri, 15 Apr 2016 19:50:43 +0000
Message-ID: <14664.c210616002@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-210616002
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I remove the libiconv input in gettext and fix the bad stripping in glibc's builder.sh, I get:

```
shrinking /nix/store/hp8b3n8d8rf8prywdzrdz3jdzqpc6s3q-glibc-2.23-armv7l-unknown-linux-gnueabi-static/lib/libieee.a
wrong ELF type
patching script interpreter paths in /nix/store/hp8b3n8d8rf8prywdzrdz3jdzqpc6s3q-glibc-2.23-armv7l-unknown-linux-gnueabi-static
shrinking RPATHs of ELF executables and libraries in /nix/store/l00n1xxqkrkwwsil68c0cf0jrgggn7vx-glibc-2.23-armv7l-unknown-linux-gnueabi-debug
find: '/nix/store/l00n1xxqkrkwwsil68c0cf0jrgggn7vx-glibc-2.23-armv7l-unknown-linux-gnueabi-debug': No such file or directory
crossStrip
cross stripping (with flags -S) in  /nix/store/66ssykk2h76lfhr3mzksj7qvwyjp52lq-glibc-2.23-armv7l-unknown-linux-gnueabi/lib  /nix/store/66ssykk2h76lfhr3mzksj7qvwyjp52lq-glibc-2.23-armv7l-unknown-linux-gnueabi/lib64  /nix/store/66ssykk2h76lfhr3mzksj7qvwyjp52lq-glibc-2.23-armv7l-unknown-linux-gnueabi/libexec
armv7l-unknown-linux-gnueabi-strip:/nix/store/66ssykk2h76lfhr3mzksj7qvwyjp52lq-glibc-2.23-armv7l-unknown-linux-gnueabi/lib/libc.so: File format not recognized
armv7l-unknown-linux-gnueabi-strip:/nix/store/66ssykk2h76lfhr3mzksj7qvwyjp52lq-glibc-2.23-armv7l-unknown-linux-gnueabi/lib/libpthread.so: File format not recognized
armv7l-unknown-linux-gnueabi-strip:/nix/store/66ssykk2h76lfhr3mzksj7qvwyjp52lq-glibc-2.23-armv7l-unknown-linux-gnueabi/lib/gconv/gconv-modules: File format not recognized
builder for ‘/nix/store/0bm6vx6x2mr6smrx2q120m6vx0h4l9jv-glibc-2.23-armv7l-unknown-linux-gnueabi.drv’ failed to produce output path ‘/nix/store/l00n1xxqkrkwwsil68c0cf0jrgggn7vx-glibc-2.23-armv7l-unknown-linux-gnueabi-debug’
cannot build derivation ‘/nix/store/0w447vsfk7wjkcr3qwyp2hkmj08vqnsh-build.drv’: 1 dependencies couldn't be built
```

Why's the build expecting -static and -debug suffixed output paths? is this closure-size related?
