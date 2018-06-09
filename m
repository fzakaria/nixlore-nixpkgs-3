From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: file 5.33 confuses ELF shared libraries as executables [was: patchelf: cannot find section .interp on Citrix Receiver after some upgrades]
Date: Sat, 09 Jun 2018 13:29:53 +0000
Message-ID: <41729.c395969425@nixpkgs.nixlore.dev>
In-Reply-To: <41729@nixpkgs.nixlore.dev>
References: <41729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41729#issuecomment-395969425
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Narrowed it down to `file: 5.32 -> 5.33`  #39063

Before:

```
$ nix-shell --pure -p file --command 'file /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/libc-2.27.so'
/nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/libc-2.27.so: ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/ld-linux-x86-64.so.2, BuildID[sha1]=da1a3d5c1cb27f3595f5c7679f747fb062f6a109, for GNU/Linux 2.6.32, not stripped
```

After:
```
$ nix-shell --pure -p file --command 'file /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/libc-2.27.so'
/nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/libc-2.27.so: ELF 64-bit LSB pie executable x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/ld-linux-x86-64.so.2, BuildID[sha1]=da1a3d5c1cb27f3595f5c7679f747fb062f6a109, for GNU/Linux 2.6.32, not stripped
                                                                                            ^^^^^^^^^^
```

Note `ELF 64-bit LSB shared object` vs `ELF 64-bit LSB pie executable`.
