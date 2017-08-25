From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox cherry-picks are breaking 17.03
Date: Fri, 25 Aug 2017 16:02:40 +0000
Message-ID: <28553.c324964027@nixpkgs.nixlore.dev>
In-Reply-To: <28553@nixpkgs.nixlore.dev>
References: <28553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28553#issuecomment-324964027
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's really firefox causing the issue.
The rustc build log shows:
> failures:
>     net::tcp::tests::fast_rebind

I'm able to build pkgs.rustc without any issues:
```
$ git log -1 | head -2
commit 3f96be21d04600857e2748418e95d8edbecb74db
Merge: f7ff041d03 74c3c2c039
$ nix-build . -A pkgs.rustc
/nix/store/a4k3xqygkw6alpnr3l61cd0fw15w61nf-rustc-1.15.1
```

Though the path is different, it shows that rustc in general is building. I haven't been able to figure out through which path hydra is trying to build that rustc.
Looking at the error message from hydra it could even be just a random failure (socket already in use).
So how can we identify what hydra is actually trying to build?
