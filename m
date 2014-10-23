From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Thu, 23 Oct 2014 13:00:15 +0000
Message-ID: <1424.c60234590@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60234590
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I have in progress work here. Basically, during the bootstrap, we'll:
1. build final `glibc`, named `glibc-and-bash-${some-version-string}` with `system` and friends pointing to `$out/bin/sh`
2. build final `bash`, named the same as final `glibc`
3. have a knot-tying derivation that:
   1. copies the final `glibc` to `$out`, rewriting references to `glibc` to `$out`
   2. removes `$out/bin/sh`
   3. copies the final `bash` to `$out`, rewriting references to `glibc` and `bash` to `$out`

The result of the knot-tying derivation will then be used as _both_ `bash` and `glibc` for every other package in the final stdenv/pkgs set.

Objections?
