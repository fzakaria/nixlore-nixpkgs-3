From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Sat, 28 Feb 2015 15:35:08 +0000
Message-ID: <6390.c76530648@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-76530648
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe Setting `NIX_CFLAGS_COMPILE` as you suggest doesn't seem to workaround for me. After I try that, I get:

```
$ ghc -o foo foo.hs
Linking foo ...
ld: library not found for -lm
clang-3.5: error: linker command failed with exit code 1 (use -v to see invocation)
```

Presumably I also need to update some flag that sets the `LD_LIBRARY_PATH` (or whatever the Darwin equivalent is).

**Update:**

This works:

```
NIX_CFLAGS_COMPILE="-idirafter /usr/include" NIX_LDFLAGS="-L/usr/lib" ghc -o foo foo.hs
```
