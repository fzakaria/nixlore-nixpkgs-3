From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: possibly map all UIDs?
Date: Tue, 20 Oct 2015 20:44:12 +0000
Message-ID: <10496.c149696337@nixpkgs.nixlore.dev>
In-Reply-To: <10496@nixpkgs.nixlore.dev>
References: <10496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10496#issuecomment-149696337
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at fakeroot sources, tried building with -DFAKEROOT_DEBUGGING=1 and running with `FAKEROOT_DEBUG=1 fakeroot [...]`. It didn't give any of the debug output I saw in the source code. (Did I make a typo?)

Fakeroot is apparently implemented with LD_PRELOAD and a server/client architecture over TCP. I had difficulties deciphering the strace output, but it ends up with this anyway:

```
13701 fchownat(AT_FDCWD, "test-file", 0, 0, 0) = -1 EINVAL (Invalid argument)
```

I tried running faked (the server part) by itself, because it has a --debug flag. But when trying to connect the client, from another chroot-env, it failed with "no nesting support" or something. I'll have to re-try using the same chroot-env.
