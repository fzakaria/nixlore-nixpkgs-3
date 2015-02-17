From: "NickAger" <NickAger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Tue, 17 Feb 2015 16:13:57 +0000
Message-ID: <6390.c74694541@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-74694541
X-GitHub-Login: NickAger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a lack of command-line tools:
```
$ xcode-select --install
xcode-select: error: command line tools are already installed, use "Software Update" to install updates
```
and I can install packages from nix without errors e.g.:
```
$ nix-env -i hello
...
$ hello
Hello, world!
```
the problem is that the haskell and cabal that I've installed using nix appear to install fine but then fail with "fatal error: 'math.h' file not found" when I try to use `cabal install <package>` e.g.
```
$ cabal install aeson haskell-src-exts
.
.
fatal error: 'math.h' file not found
```
However if I install haskell from http://ghcformacosx.github.io then `cabal install <package>` works without producing header file errors. However I'd like to install Haskell using nix so I keep in sync with releases.
