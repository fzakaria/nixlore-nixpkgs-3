From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Sat, 17 Mar 2018 13:59:57 +0000
Message-ID: <33903.c373922212@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#issuecomment-373922212
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant is that my code is meant to work with rock files (it wouldn't be too hard to add rockspec but for now I just focus on passing nox-review. I hacked around the problem via copying lua.h in sundown's folder so I an now install sundown. I had to fix the lua setup-hook.sh, previously I only added folders that existed to LUA_PATH, then realized my check was wrong, disabled it, but it ended up with what I expected, the very long value of LUA_PATH generated this kind of error
```
unpacking source archive /nix/store/y4jjbsi5dlv838lj7jpmb4df1firp3ab-efl-1.20.6.tar.xz
/nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv/setup: line 792: /nix/store/2p00w952ljb1172nsf3jm7nsjgsw5qpw-gnutar-1.30/bin/tar: Argument list too long
/nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv/setup: line 792: /nix/store/aakgkcvw6j54zg38zrn1w00sgxx0zj8b-xz-5.2.3-bin/bin/xz: Argument list too long
do not know how to unpack source archive /nix/store/y4jjbsi5dlv838lj7jpmb4df1firp3ab-efl-1.20.6.tar.xz
```
so I fixed my checks and it now works again .. fiew
