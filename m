From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make mkDerivation lazier
Date: Wed, 09 Mar 2016 22:18:16 +0000
Message-ID: <11094.c194535375@nixpkgs.nixlore.dev>
In-Reply-To: <11094@nixpkgs.nixlore.dev>
References: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094#issuecomment-194535375
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm `nix-env` is rather sloppy and uses the asserts to stop search for reverse dependencies. So in order to make the patch work we need to implement a function that calculates reverse dependencies. The [Haskell reverse dependency monitor](https://hackage.haskell.org/package/packdeps-0.4.2.1/docs/Distribution-PackDeps.html) does exactly this.

@shlevy I don’t see any reason why mkDerivation should be as strict as it is. The lazier the better and the more powerful. Making it lazy is trivial (as you see from the patch) and uses clean and well understood concepts, while creating `__toString` adds another layer of complexity to nixpkgs.
Maybe you see something I don’t.
