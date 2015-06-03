From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Wed, 03 Jun 2015 17:00:40 +0000
Message-ID: <6390.c108524283@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-108524283
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the OP issue as well (today). `math.h not found`, when using cabal and ghc from the nix store in a standard user env (not in a nix-shell).
``` bash
λ Davids-MacBook-Pro fooba → cabal install -j byteable
Resolving dependencies...
Notice: installing into a sandbox located at
/Users/dmj/Desktop/fooba/.cabal-sandbox
Configuring byteable-0.1.1...
Failed to install byteable-0.1.1
Build log ( /Users/dmj/Desktop/fooba/.cabal-sandbox/logs/byteable-0.1.1.log ):
cabal: Error: some packages failed to install:
byteable-0.1.1 failed during the configure step. The exception was:
user error ('/Users/dmj/.nix-profile/bin/ghc' exited with an error:

In file included from
/var/folders/m_/z586qg2d7gg1flh7y3nvw5600000gn/T/ghc86060_0/ghc86060_4.c:1:0:


In file included from
/nix/store/rwka3g6157dj636zsxvggzrkkh33pwil-ghc-7.10.1/lib/ghc-7.10.1/include/Rts.h:30:0:


/nix/store/rwka3g6157dj636zsxvggzrkkh33pwil-ghc-7.10.1/lib/ghc-7.10.1/include/Stg.h:69:10:
fatal error: 'math.h' file not found
#include <math.h>
^
1 error generated.
)
```
Is the recommended solution still (since February) to export this environment variable?
```
export NIX_CFLAGS_COMPILE="-idirafter /usr/include
```
Update, this fixed it (in my bashrc):
```
export NIX_CFLAGS_COMPILE="-idirafter /usr/include"                                                                                                                             
export NIX_CFLAGS_LINK="-L/usr/lib"  
```
