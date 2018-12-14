From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Fri, 14 Dec 2018 18:39:07 +0000
Message-ID: <51971.c447415514@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#issuecomment-447415514
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why this is a nixpkgs issue? If you think Cabal is wrong here then shouldn't we fix it there?

This is a Nixpkgs issue, because the PR is directed to a repository called "nixpkgs". I have no opinion on whether Cabal is doing the right thing or not. I just have an opinion on what I want the Nixpkgs generic Haskell builder to do.


> Second, `If it's possible to compile and link an executable that will break at runtime or behave strangely at runtime` is _way_ too high a bar!

That is the bar we've had for the last couple of years and I see no reason to lower it.

> If package `foo` has a type `Foo` with a `Show` and `Read` instance, could I `show` a `Foo` from `foo-1.0.0` and try to `read` the resulting string back into a `foo-2.0.0` `Foo` and have issues? Of course.

There you go. Fortunately, we don't have any of that crap in Nixpkgs because our generic builder makes sure that you cannot do such a thing.

> Can I accidentally pass a `Foo` from `foo-1.0.0` to a function expecting a `foo-2.0.0`? 

I don't know for sure. I haven't thought about these problems long enough to feel comfortable having an opinion. I don't know how these things interact with FFI or inlineable class methods or any other of the advanced type machinery modern ghc versions offer. I am not an expert in these things.

> What specific question would a ghc developer be able to help us answer? 

"When we compile a Haskell executable that references multiple versions of the same library in its dependency tree, will the compiler guarantee that the resulting binary works properly? Or rather, can we rely on the compiler (or linker) to fail if it won't?"

> Third, there are real use cases that are doing a completely reasonable thing here that are broken by this. If this approach is not OK, what do you suggest we do?

1. Fix you code to work with the same version of megaparsec consistently.
2. Create your own derived version of the generic Haskell builder and use that to build binaries that the Nixpkgs version won't let you build.
3. Don't use the generic Haskell builder at all.
