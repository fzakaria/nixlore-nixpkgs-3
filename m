From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging dracut
Date: Fri, 17 Jan 2020 04:00:47 +0000
Message-ID: <77858.c575454387@nixpkgs.nixlore.dev>
In-Reply-To: <77858@nixpkgs.nixlore.dev>
References: <77858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77858#issuecomment-575454387
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It generates a `Makefile.inc` with:

```
  prefix ?= /usr
  libdir ?= /usr/lib
  datadir ?= /usr/share
  sysconfdir ?= /usr/etc
  sbindir ?= /usr/sbin
  mandir ?= /usr/share/man
  enable_documentation ?= yes
  bindir ?= /usr/bin
  KMOD_CFLAGS ?= -I/nix/store/7wg0l9szgl79jn1dqghr2rzxwsns97pq-kmod-26/include
  KMOD_LIBS ?= -L/nix/store/7wg0l9szgl79jn1dqghr2rzxwsns97pq-kmod-26/lib -lkmod
```

I think a few other variables still need to be setup.
