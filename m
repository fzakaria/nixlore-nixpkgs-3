From: "nrolland" <nrolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Sun, 31 May 2015 17:57:50 +0000
Message-ID: <6390.c107227971@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-107227971
X-GitHub-Login: nrolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmatsushita just ran into the same. 

``` shell
$cabal build          
..
Linking dist/build/site/site ...
ld: framework not found Cocoa
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
```

so you used cabal2nix to create a shell and compiled from there ?

edit : it seems to be the case from what you documented [here](https://iilab.org/news/2015-03-27-nix-osx-haskellng-hakyll.html). works for me too
