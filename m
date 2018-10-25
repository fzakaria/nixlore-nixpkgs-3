From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces invalid executables when Musl is used as a libc
Date: Thu, 25 Oct 2018 14:29:56 +0000
Message-ID: <49071.c433073860@nixpkgs.nixlore.dev>
In-Reply-To: <49071@nixpkgs.nixlore.dev>
References: <49071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49071#issuecomment-433073860
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect that `hardeningEnable = ["pie"];` should also work, but it doesn't:
```
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/88ae8f7d.tar.gz nix-build -E 'let pkgs = (import <nixpkgs> {}).pkgsMusl; in pkgs.hello.overrideDerivation(_: {CFLAGS="-fuse-ld=gold"; hardeningEnable = ["pie"]; })'
```
Contrary to expectations, this doesn't seem to add the pie flags.
