From: "jmatsushita" <jmatsushita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Fri, 27 Mar 2015 20:00:40 +0000
Message-ID: <6390.c87072698@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-87072698
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, I also bumped into this when trying to run cabal from the user environment using `haskellngPackages.ghcWithPackages`. Things work using nix-shell. I exported these flags as suggested by @jml 

```
NIX_CFLAGS_COMPILE="-idirafter /usr/include"
NIX_LDFLAGS="-L/usr/lib"
```

But I get this error

```
$ cabal build 
...
Linking dist/build/site/site ...
ld: framework not found Cocoa
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
```
