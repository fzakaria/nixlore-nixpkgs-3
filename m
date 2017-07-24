From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc5 and gcc6 cannot compile static binaries: undefined reference to __memcpy_chk
Date: Mon, 24 Jul 2017 00:47:20 +0000
Message-ID: <21630.c317294525@nixpkgs.nixlore.dev>
In-Reply-To: <21630@nixpkgs.nixlore.dev>
References: <21630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21630#issuecomment-317294525
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djhshih You aren't still having trouble with this, are you?

With a recent checkout of nixpkgs, this is what I get:

```
$ make check
# dynamic link
nm memcpy | grep memcpy
                 U memcpy@@GLIBC_2.14
nm memcpy-fort | grep memcpy
                 U __memcpy_chk@@GLIBC_2.3.4
nm memcpy-nofort | grep memcpy
                 U memcpy@@GLIBC_2.14
# static link
nm memcpy-static | grep memcpy
000000000041a970 T memcpy
000000000045e400 W wmemcpy
000000000045e400 T __wmemcpy
nm memcpy-static-fort | grep memcpy
000000000041a800 T memcpy
00000000004353c0 T __memcpy_chk
000000000045e490 W wmemcpy
000000000045e490 T __wmemcpy
nm memcpy-static-nofort | grep memcpy
000000000041a970 T memcpy
000000000045e400 W wmemcpy
000000000045e400 T __wmemcpy
```

I'll close this issue shortly if there aren't any similar outstanding issues.

Might be interesting to bisect and see where/when things changed, but I have more pressing things to tend to... (brownie points for anyone who does this :P)
