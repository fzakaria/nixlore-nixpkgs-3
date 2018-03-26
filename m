From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl-fts: setup-hook to add -lfts, use in xar and libselinux
Date: Mon, 26 Mar 2018 19:17:23 +0000
Message-ID: <37885.c376280327@nixpkgs.nixlore.dev>
In-Reply-To: <37885@nixpkgs.nixlore.dev>
References: <37885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37885#issuecomment-376280327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37885&attempt_id=655fcab1-9ba8-4d7d-b823-e012d8167aa4)

Attempted: musl-fts, xar

The following builds were skipped because they don't evaluate on x86_64-darwin: libselinux

Partial log (click to expand)
```
 /nix/store/b77377767pk2fyw5yz2x6lwh0i84z84m-coreutils-8.29/bin/install -c -m 644 fts.h '/nix/store/hm4vzc0i7i5yx2i1h9fwh8vxxk50jyh7-musl-fts-2017-01-13/include'
 /nix/store/b77377767pk2fyw5yz2x6lwh0i84z84m-coreutils-8.29/bin/mkdir -p '/nix/store/hm4vzc0i7i5yx2i1h9fwh8vxxk50jyh7-musl-fts-2017-01-13/lib/pkgconfig'
 /nix/store/b77377767pk2fyw5yz2x6lwh0i84z84m-coreutils-8.29/bin/install -c -m 644 musl-fts.pc '/nix/store/hm4vzc0i7i5yx2i1h9fwh8vxxk50jyh7-musl-fts-2017-01-13/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-musl-fts-2017-01-13.drv-0/source'
post-installation fixup
strip is /nix/store/5fc1zygrlgfdzkfk1hajdw81czs5v9y9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hm4vzc0i7i5yx2i1h9fwh8vxxk50jyh7-musl-fts-2017-01-13/lib
patching script interpreter paths in /nix/store/hm4vzc0i7i5yx2i1h9fwh8vxxk50jyh7-musl-fts-2017-01-13
/nix/store/hm4vzc0i7i5yx2i1h9fwh8vxxk50jyh7-musl-fts-2017-01-13
/nix/store/rn78g8xjk0pq1ydxqwvgilwfq33i2655-xar-1.6.1
```
