From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: ship with development headers
Date: Sun, 25 Feb 2018 19:38:30 +0000
Message-ID: <35568.c368337878@nixpkgs.nixlore.dev>
In-Reply-To: <35568@nixpkgs.nixlore.dev>
References: <35568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35568#issuecomment-368337878
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nodejs package already has an /include/node folder but it's missing some files:
```
0a1
> android-ifaddrs.h
12a14,30
> openssl
> pthread-barrier.h
> stdint-msvc2008.h
> tree.h
> uv-aix.h
> uv-bsd.h
> uv-darwin.h
> uv-errno.h
> uv.h
> uv-linux.h
> uv-os390.h
> uv-posix.h
> uv-sunos.h
> uv-threadpool.h
> uv-unix.h
> uv-version.h
> uv-win.h
21a40,41
> zconf.h
> zlib.h
```

Maybe there is a way to generate those at build time..
