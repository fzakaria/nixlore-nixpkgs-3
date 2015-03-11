From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: 'amazonkaEnv' is broken
Date: Wed, 11 Mar 2015 21:27:15 +0000
Message-ID: <6584.c78375597@nixpkgs.nixlore.dev>
In-Reply-To: <6584@nixpkgs.nixlore.dev>
References: <6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6584#issuecomment-78375597
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so basically we need a) to have the non-core version of the library override the core version and b) to build all packages in the env against the non-core version (that is, the package set chaining stuff I was talking about in my earlier comment). `ignoreCollisions` does fix a), but it fixes too much, as it won't catch cases where b) matters until run time (but it does work when no other packages in the env depend on the overridden core packages, or when all packages in the env are properly built from the same set).

I think the ideal thing to do would be to have each core package in a separate output of ghc, which would then not be part of the env unless explicitly requested. This also dovetails with the "reduce ghc closure size" investigation I did: Even with `lib` in a separate output, with all of the core libraries (in all of their forms, shared and static and debug etc.) together with librts there was pretty much no savings relative to single output.

@thoughtpolice not sure how involved you are in the build system of ghc, but do you know offhand if it's possible to configure the ghc installation to put different packages in different prefixes?

@edolstra Any reason to expect problems from a derivation having dozens of outputs?
