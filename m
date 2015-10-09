From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Fri, 09 Oct 2015 08:33:29 +0000
Message-ID: <10215.c146796690@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-146796690
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mayhewluke, 

> I've tested declaring the built-in packages that way, but it doesn't seem to work.

you are right, the `haskell.packages.ghcjs` package set is built with `ghcjs`, not `ghc`. We'll need a variant of that package set that uses `ghc` instead. For testing purposes, you can simply define such a package set by overriding the `ghc` argument to `haskell.packages.ghcjs`.
