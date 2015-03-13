From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Fri, 13 Mar 2015 21:41:26 +0000
Message-ID: <6390.c79438750@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-79438750
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having issues with Haskell and OSX.

I installed nix just fine. I then followed these steps to install haskellPackageNg:

http://stackoverflow.com/questions/27968909/how-to-get-cabal-and-nix-work-together/27970684#27970684

And when I run `cabal init`, I get the following error:

```
cabal: The program 'ghc' version >=6.4 is required but it could not be found.
```

Moreover, if I run `cabal build` in a directory where I already have a cabal file (no `cabal init` necessary), building the project fails at linking with the following error:

```
ld: library not found for -lSystem
```

Does this latter error have something to do with what you're saying about `libSystem`, @gridaphobe ?
