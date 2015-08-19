From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate derivation for haskell tests?
Date: Wed, 19 Aug 2015 21:01:04 +0000
Message-ID: <9281.c132782162@nixpkgs.nixlore.dev>
In-Reply-To: <9281@nixpkgs.nixlore.dev>
References: <9281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9281#issuecomment-132782162
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti for the first point, we could invert the relationship and leave the current derivation with tests enabled, but add a special `build` attribute that will contain the library, but without running any tests. `build` would only depend on `build` of dependencies, will the derivation itself will depend on the other packages + it's own `build`.

As for the second point, that'll be a problem. Even running the tests separately as @ryantrinkle proposes has a problem, since even just running the tests is difficult without cabal support. The only way I see to solve this is to have `build` produce an `out` path of the _working directory_ of the cabal build, so that we can still run `cabal test`. That has it's own problems, however:
1. More store paths
2. Increased disk space usage, since all the temporary objects will be in the store too (they can be garbage-collected after builds have completed though)

Perhaps we can find a way to have cabal use an already-installed version of a library to compile and run the tests? If that feature is not yet supported, it would be useful to have, so maybe it can be added. But before this happens, I see not good way to implement this :-(
