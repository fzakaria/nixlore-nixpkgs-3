From: "bergmark" <bergmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-fay haskell-fayBase
Date: Thu, 01 May 2014 13:06:49 +0000
Message-ID: <2294.c41908107@nixpkgs.nixlore.dev>
In-Reply-To: <2294@nixpkgs.nixlore.dev>
References: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294#issuecomment-41908107
X-GitHub-Login: bergmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way this heuristic works is that fay checks where it's own data-files directory is located by importing its own Paths module, this is typically something like `~/.cabal/share/x86_64-osx-ghc-7.8.2/fay-0.20/`, it then uses `ghc-pkg describe` to find the version number of the requested package (fay-base in this example). It may end up with `fay-base` and `0.19.1.2`, and then it replaces the package name and version in the path it got for fay so we end up with ``~/.cabal/share/x86_64-osx-ghc-7.8.2/fay-base-0.19.1.2/` and then adds that folder as an include directory.

I'm assuming this doesn't match the data-files hierarchy that nix has, otherwise it would just work.

And no, `ghc-pkg describe` does not know about share directories, this is a Cabal-only concept AFAIK.
