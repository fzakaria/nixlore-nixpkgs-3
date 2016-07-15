From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override doesn't compose
Date: Fri, 15 Jul 2016 20:24:26 +0000
Message-ID: <16394.c233060788@nixpkgs.nixlore.dev>
In-Reply-To: <16394@nixpkgs.nixlore.dev>
References: <16394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16394#issuecomment-233060788
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overrides to create this custom set are changing the version of a few packages compared to what's in nixos-16.03 and adding several packages which are not in hackage. I also do builds with `mkDerivation` overriden to help generate a local hoogle server.

Any of the use cases for `.override` such as changing the source for a package, or compiling things with profiling enabled are harder because the package set we're compiling against has already been overriden. 

Using the `extraHaskellOverrides` workaround is not difficult to use, but it's a shame to lose the consistency which would be afforded by being able to stack overrides.
