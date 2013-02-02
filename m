From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-7.0.4-binary build failure: ghc-cabal unsupported operation
Date: Sat, 02 Feb 2013 11:01:07 +0000
Message-ID: <286.c13027844@nixpkgs.nixlore.dev>
In-Reply-To: <286@nixpkgs.nixlore.dev>
References: <286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286#issuecomment-13027844
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix cannot compile GHC, because the system call `epoll_create(2)` fails. I'm not sure how to explain this phenomenon. The epoll man page says:

> epoll_create() was added to the kernel in version 2.6.  Library support is provided in glibc starting with version 2.3.2.

This means that your kernel is recent enough to have that system call. So the error can only be caused by a version of glibc that is too old -- i.e. older than version 2.3.2. The binary version of GHC that's used to compile the real GHC should use the glibc from Nix -- which is far more recent than 2.3.x -- so this error is pretty strange.

Could you please run the command

```
ldd /import/c/w/cmhoward2/theta/nixstore/27c1qbk44dcqzazh21h3clmbj6i4mjld-ghc-7.0.4-binary/ghc
```

and let me know the output? I would like to see which version of glibc your binary compiler refers to.
