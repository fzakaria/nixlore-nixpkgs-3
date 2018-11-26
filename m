From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgresql-libpq fails to link on Darwin
Date: Mon, 26 Nov 2018 23:35:08 +0000
Message-ID: <50902.c441841324@nixpkgs.nixlore.dev>
In-Reply-To: <50902@nixpkgs.nixlore.dev>
References: <50902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50902#issuecomment-441841324
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to fix this on this branch: https://github.com/endgame/nixpkgs/tree/haskell-postgres-libpq

In 81ff25d23fcbf783ff9337c573e76e64e959e874 I add a `postgresql.lib` dependency to `haskellPackages.postgresql-libpq`, but that causes the build to fail earlier in building `postgresql`. These appear to be the critical lines:

```ar crs libpgtypes.a numeric.o datetime.o common.o dt_common.o timestamp.o interval.o pgstrcasecmp.o
error: /nix/store/p1zg3dnaaglqm34pq12ynfa2pc3r2lq8-cctools-port-895/bin/ranlib: can't open file: libpgtypes.a (No such file or directory)
ar: internal ranlib command failed
```
[build.log](https://github.com/NixOS/nixpkgs/files/2617687/build.log)
