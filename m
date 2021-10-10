From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extension that uses native messaging does not work
Date: Sun, 10 Oct 2021 06:58:38 +0000
Message-ID: <47340.c939418989@nixpkgs.nixlore.dev>
In-Reply-To: <47340@nixpkgs.nixlore.dev>
References: <47340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-939418989
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically, the problem comes from Firefox looking for a path in `/usr/lib/` that does not exist in NixOS

we could make that path exist ...

> I've done some tracing on this: Firefox is not looking in MOZ_SYSTEM_DIR for native messaging hosts. I suspect there was a change related to policies that disabled this.

... or use a ld_preload library to resolve fstat/open syscalls from `/usr/lib` to `$MOZ_SYSTEM_DIR` >: D
i made something similar (rewrite fstat/open syscalls) [here](https://github.com/milahu/nodejs-hide-symlinks)

```
$ strace firefox 2>&1 | grep /usr/lib 
newfstatat(AT_FDCWD, "/usr/lib", 0x7ffee5d75160, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/lib32", 0x7ffee5d75160, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/lib64", 0x7ffee5d75160, 0) = -1 ENOENT (No such file or directory)
```

> or use a ld_preload library

edit: no, firefox is statically linked

&rarr; maybe there is a fork of firefox, where either MOZ_SYSTEM_DIR is parsed,
or which is dynamically linked, so we can use ld_preload
