From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python packageOverrides improvements
Date: Sat, 09 May 2020 15:27:23 +0000
Message-ID: <87388.c626192573@nixpkgs.nixlore.dev>
In-Reply-To: <87388@nixpkgs.nixlore.dev>
References: <87388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87388#issuecomment-626192573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Does my change then remove the need to do that?

I don't think so. Consider you override *both* the interpreter build, and a package in the package set. In that case you really still need to pass `self = python;` to make it use that Python. Thus, your change should not be needed then.

https://github.com/NixOS/nixpkgs/blob/a68a408a7ff80ef8e573d6b922ee824f68122292/pkgs/development/interpreters/python/default.nix#L20-L23

This is why I regret introducing the `passthru` to Python instead of just adding everything to `pythonPackages` like it's done for Haskell. It's ugly but way more practical.

> Exposing packageOverrides is a nice simple change that makes multiple
overrides possible, if not pretty.  It doesn't stop us doing it better
later, but I don't have the capacity to do that now.

I've said before this probably should go via an RFC but frankly I don't see that happening. This change is simple and very useful so IMO its good.
