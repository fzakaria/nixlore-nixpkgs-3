From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Sat, 26 May 2018 21:29:21 +0000
Message-ID: <41029.c392289243@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-392289243
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That doesn't work because not all haskellPackages packages have a Hackage homepage.

It would be fine to change our package set so that Hackage package refer `meta.homepage` to Hackage rather than the URL given in the Cabal file. Those URLs are oftentimes flat out wrong. The  Hackage URL, however, is definitely correct and it's also not going to disappear over time, so arguable it's more valuable for our users.

Generally speaking, I think this problem should be solved in the code that generates the package list, i.e. there should be some general-purpose mechanism that maps from a nested attribute path into a prefixed package name so that `haskellPackages.foo` can come out as `haskell-${haskellPackages.foo.name}`. The same mechanism can be useful for other cases, like Emacs packages, gnome packages, and whatnot.
