From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Feldspar does not compile with Syntactic >= 2.0
Date: Thu, 01 Oct 2015 10:21:41 +0000
Message-ID: <10164.c144687868@nixpkgs.nixlore.dev>
In-Reply-To: <10164@nixpkgs.nixlore.dev>
References: <10164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10164#issuecomment-144687868
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does the nix package for Feldspar ignore the version bounds in the cabal file?

Hackage contains 60,504 builds, i.e. unique (package,version) pairs. Nixpkgs cannot distribute all of them as this would blow up our package database to approx. 5 times the size it is today (12,284 packages in the top level). So we have to choose which builds we distribute and which ones we don't, and our policy is to distribute the latest version of every package plus some older versions if they're recommended by [Stackage](http://stackage.org/).

Now, [`feldspar-language`](https://hackage.haskell.org/package/feldspar-language) doesn't seem to be actively maintained and it has plenty of [outdated version constraints](http://packdeps.haskellers.com/feed?needle=feldspar-language). Since we don't package those old versions, we cannot build `feldspar-language`.

> And is there an easy fix for these kinds of issues?

The best solution is to lobby upstream @Feldspar to release updated versions of their packages that compile with recent versions of their dependencies. If they'd make an effort to get their packages accepted into Stackage, then it would be pretty much guaranteed that Nix can build them.

Alternatively, it is possible to add the missing old versions to [`configuration-hackage2nix.yaml`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L36) to make sure that future versions of Nixpkgs contain them. Then it's possible to configure an override in [`configuration-common.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix) that passes the appropriate versions to the build of `feldspar-language` to make it succeed. That approach may not be easy, however, because the old dependencies of `feldspar-language` may themselves have outdated dependencies that are missing, which means that you'll need to figure out some kind of transitive closure of missing packages and add more than one override to get things compiling again. Generally speaking, this kind of special configuration is frowned upon because these things tend to bit-rot quickly and end up cluttering our config files with information that stopped serving a purpose at some point but nobody knows for sure so we cannot easily delete it. The overrides would certainly all break if `feldspar-language` ever _did_ release an updated version that changes the dependencies. Everything would be much easier, really, if this issue would be fixed upstream.
