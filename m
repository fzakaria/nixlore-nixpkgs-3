From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk11_headless: fix the build on amd64
Date: Thu, 13 Dec 2018 08:07:50 +0000
Message-ID: <51860.c446877660@nixpkgs.nixlore.dev>
In-Reply-To: <51860@nixpkgs.nixlore.dev>
References: <51860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51860#issuecomment-446877660
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan I tried to switch this over to `configureFlags` in https://github.com/ivan/nixpkgs/commit/f97a095aa774244d20c2cf8e068c30572060526d, but the build fails with:

```
Using autoconf at /nix/store/sbyml1y5m5d6zp4mf9lrb7n5x7p8bkfj-autoconf-2.69/bin/autoconf [autoconf (GNU Autoconf) 2.69]
configure: error: unrecognized option: `-Wno-error=format-contains-nul'
Try `/build/jdk11u-jdk-11.0.1+13/configure --help' for more information
```

That happens with or without the inner `\"` quotes.

I suspect this used `configureFlagsArray` because [`configureFlags` doesn't appear to retain spaces inside arguments?](https://github.com/NixOS/nixpkgs/pull/45886#issuecomment-417864406)
