From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackaudio: 1.9.11-RC1 -> 1.9.12
Date: Mon, 15 Jan 2018 05:16:08 +0000
Message-ID: <33493.c357584962@nixpkgs.nixlore.dev>
In-Reply-To: <33493@nixpkgs.nixlore.dev>
References: <33493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33493#issuecomment-357584962
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the build of `libjack2` on darwin because some patch no longer applies:

```
> nix-build -A libjack2
these derivations will be built:
  /nix/store/377r3ixjq46ns9ygrvj0aj20l6hwg5p9-libjack2-1.9.12.drv
building path(s) ‘/nix/store/9a7b77hf6dlx2phg3zffhn0knxkxclb9-libjack2-1.9.12’
unpacking sources
unpacking source archive /nix/store/y3lrh1djz5v6ib548fjxx64gcbdhc4fj-source
source root is source
patching sources
applying patch /nix/store/r6sjxxbg9rpsm58rji4xq474rfidp0mg-clang.patch
patching file tests/test.cpp
Hunk #1 FAILED at 479.
1 out of 2 hunks FAILED -- saving rejects to file tests/test.cpp.rej
builder for ‘/nix/store/377r3ixjq46ns9ygrvj0aj20l6hwg5p9-libjack2-1.9.12.drv’ failed with exit code 1
```
