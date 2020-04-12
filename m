From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Socket path too long on macOS (regression)
Date: Sun, 12 Apr 2020 08:09:55 +0000
Message-ID: <84803.c612579894@nixpkgs.nixlore.dev>
In-Reply-To: <84803@nixpkgs.nixlore.dev>
References: <84803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84803#issuecomment-612579894
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that it either breaks for single-user or for builds using the nix-daemon, the latter causing failures on hydra which was very annoying.

Firstly this is caused by the fact that the length of unix domain sockets are limited to [~100 characters](http://man7.org/linux/man-pages/man7/unix.7.html). The initial fix https://github.com/NixOS/nixpkgs/commit/57a0224a426f1623e4cc2559b1a0f3169f67c561  used `/tmp` instead of TMPDIR making the paths much shorter.

While that solves the issue it also causes permission issues for consecutive builds using the nix-daemon because the prefix is no longer unique. To mitigate this I used the build prefix that nix creates, which is guaranteed to be unique per build https://github.com/NixOS/nixpkgs/commit/77a9745d7ac675883fdbe8c448b5b94904cd2d2a. However where NIX_BUILD_TOP is created depends on TMPDIR once again, which for single-user will use TMPDIR again.

```
$ nix-build --store daemon
/private/tmp/nix-build-foo.drv-0
$ nix-build --store local
/private/var/folders/jf/2khhhlb53_jd54vf1wk60j2w0000gn/T/nix-build-foo.drv-0
```

I would recommend using the nix-daemon if you're frequently building things locally for a number of reasons, but for a single-user install this can be overridden.

```
$ TMPDIR=/tmp nix-build --store local
/private/tmp/nix-build-foo.drv-0
```

See https://github.com/NixOS/nix/pull/3488
