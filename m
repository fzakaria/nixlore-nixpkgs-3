From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, but disable parallel builds on that arch.
Date: Mon, 15 Oct 2018 02:29:36 +0000
Message-ID: <47901.c429689959@nixpkgs.nixlore.dev>
In-Reply-To: <47901@nixpkgs.nixlore.dev>
References: <47901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47901#issuecomment-429689959
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set `enableParallelBuilding = true` for GHC only:

https://github.com/NixOS/nixpkgs/compare/master...dhess:ghc-aarch64-parallel

Then I started a build and ran the following script on the `aarch64` community builder:

`while true ; do ps auxwwww | grep ghc | grep "\-j" ; sleep 5 ; done`

That was a bit naive, but it did the trick. During the `ghc843` build, this caught the following steps:

```
nixbld1  45741 1357  0.1 282352576 252088 ?    Sl   01:58   1:07 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.lhs
nixbld10 48004  441  0.1 279624492 158692 ?    Sl   01:58   0:13 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.hs
nixbld1+ 48406  829  0.1 279550760 161092 ?    Sl   01:58   0:16 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.hs
...
nixbld1  54146  536  0.1 279624492 163052 ?    Sl   02:00   0:16 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.hs
nixbld10 55709  997  0.1 279624492 163528 ?    Sl   02:00   0:19 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.hs
nixbld1+ 57453  0.0  0.1 279108368 153604 ?    Sl   02:01   0:13 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.lhs
nixbld1  54146  202  0.1 279624492 168108 ?    Sl   02:00   0:16 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.hs
...
nixbld1+ 17593  543  0.1 279477028 159904 ?    Sl   02:12   0:27 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.lhs
nixbld1+ 17593  273  0.1 279477028 165072 ?    Sl   02:12   0:27 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.lhs
nixbld1+ 25206  528  0.1 279624492 159060 ?    Sl   02:12   0:26 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.hs
nixbld1+ 26419  607  0.1 279624492 161376 ?    Sl   02:12   0:24 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.hs
nixbld1+ 28814 1402  0.1 279477028 159552 ?    Sl   02:12   0:28 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.lhs
nixbld1+ 30142 2239  0.1 279477028 156584 ?    Sl   02:12   0:22 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.lhs
```

... plus a bunch more like this towards the end of the `ghc843` build.

The good news is that `ghc843` built successfully with `enableParallelBuilding`, but I've only made this one attempt so far, so it could be luck.

However, what's odd is that now that my build has moved on to building the `haskellPackages` it needs, and even though I didn't disable parallel builds for `haskellPackages`,  I'm still seeing processes like this:

```
nixbld1+ 60981  397  0.1 279477032 161736 ?    Sl   02:15   0:19 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.lhs
nixbld1+ 61217  397  0.1 279477028 160860 ?    Sl   02:15   0:15 /nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/bz080s1vgziz7l2nd7a4smlikm6b46ki-ghc-8.4.3/lib/ghc-8.4.3 -package-db=/build/setup-package.conf.d -j64 -threaded --make -o Setup -odir /build -hidir /build Setup.lhs
```

So it looks like `-jNCPUs` is leaking through to some phases of `haskellPackages` builds; is this during `-doc` builds, maybe?

Anyway, I'm going to let it keep running to see if it can successfully build a couple of my packages.
