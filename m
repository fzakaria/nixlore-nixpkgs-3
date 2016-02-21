From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.19.6 -> 0.19.7
Date: Sun, 21 Feb 2016 01:23:51 +0000
Message-ID: <13145.c186715309@nixpkgs.nixlore.dev>
In-Reply-To: <13145@nixpkgs.nixlore.dev>
References: <13145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13145#issuecomment-186715309
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some cleanup while I was at it.

gettext, gettextWithXML and gtk3 compile fine.

After installing gettextWithXML and running `ldd $(which gettext)` I only get:

```
$ readlink $(which gettext)
/nix/store/wbpykariknr1qqdyl29f33gmj6yp1dpg-gettext-0.19.7-with-xml/bin/gettext
$ ldd $(which gettext)
    linux-vdso.so.1 (0x00007ffe517c0000)
    libc.so.6 => /nix/store/3xnbb8hkzv8nmndssknx413sd217bj56-glibc-2.21/lib/libc.so.6 (0x00007f19bb1ab000)
    /nix/store/3xnbb8hkzv8nmndssknx413sd217bj56-glibc-2.21/lib/ld-linux-x86-64.so.2 (0x00007f19bb54a000)
```
