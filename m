From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Fri, 14 Dec 2018 19:52:43 +0000
Message-ID: <51971.c447436046@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#issuecomment-447436046
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a Nixpkgs issue, because the PR is directed to a repository called "nixpkgs". I have no opinion on whether Cabal is doing the right thing or not. I just have an opinion on what I want the Nixpkgs generic Haskell builder to do.

Let me rephrase: Why should nixpkgs be opinionated here at all? I have a package that builds just fine with the normal build tools/build system of my language/ecosystem, why is nixpkgs telling me it's wrong if it's not breaking any Nix invariants?

> That is the bar we've had for the last couple of years and I see no reason to lower it.

We've never had that bar and it's fundamentally impossible. No language is free of potentially confusing runtime behavior and nothing Nix can do will fix that. Should we ban the partial prelude functions? Those can easily lead to breaking/strange behavior at runtime. What about lazy IO? The C FFI? Maybe we should restrict ourselves to Safe Haskell and write a static analyzer to ensure we upper bound our stack space as runtime?

    If package foo has a type Foo with a Show and Read instance, could I show a Foo from foo-1.0.0 and try to read the resulting string back into a foo-2.0.0 Foo and have issues? Of course.

> There you go. Fortunately, we don't have any of that crap in Nixpkgs because our generic builder makes sure that you cannot do such a thing.

OK, this was meant to be an example of why your demand was too strong. Yes, you can get weird behavior if you bypass the type system, but that's not at all unique to this situation. But sure let's spell it out.

1. I can `show` from one program and `read` it into another, which could be running mismatched versions. If we could prohibit that in nixpkgs, would you?
2. I can `show` a `Foo` and try to read it into a `Bar`. If we could prohibit that in nixpkgs, would you?
3. I can `show` a `Foo.A` and try to read it into a `Bar.A`. If we could prohibit that in nixpkgs, would you?
4. I can `show` a `Foo.A` from package `foo` and try to read it into a `Foo.A` from package `bar`. If we could prohibit that in nixpkgs, would you? Note that this one would actually be pretty easy to prevent, at least a significant subset of it, by disabling `PackageImports` in ghc.

If you're fine with 1-4, all of which our generic builder allow without a blink, why is it suddenly a problem now?

    Can I accidentally pass a Foo from foo-1.0.0 to a function expecting a foo-2.0.0?

> I don't know for sure. I haven't thought about these problems long enough to feel comfortable having an opinion. I don't know how these things interact with FFI or inlineable class methods or any other of the advanced type machinery modern ghc versions offer. I am not an expert in these things.

If you're not comfortable having an opinion, why are you pushing back against those who do, especially when we can back it up? I *do* know for sure that this is safe: To the typechecker and to the runtime, `Foo.Foo from foo 1.0.0` and `Foo.Foo from foo 2.0.0` are *completely different types*. They will never be unified with each other, and for the relevant symbols in object files/shared libraries different symbol mangling will be used. If you get into FFI, sure if the types under the hood have the same representation you could possibly get yourself into trouble, but the same is true for e.g. newtypes.

Again, to the compiler *nothing* here is meaningfully different from `Foo.Foo from foo 1.0.0` vs `Foo.Foo from bar 1.0.0`, which we do nothing to prevent.

> "When we compile a Haskell executable that references multiple versions of the same library in its dependency tree, will the compiler guarantee that the resulting binary works properly? Or rather, can we rely on the compiler (or linker) to fail if it won't?"

Again, "resulting binary works properly" is an impossible bar. No, ghc won't magically tell us that we wrote the program we wanted to right. No, ghc won't prevent us from logic errors, specification errors, etc. No, ghc is not dependently typed, linearly typed, etc. But allowing multiple versions of the same package doesn't change any of this.

> Fix you code to work with the same version of megaparsec consistently.

The code is not broken and it is sheer coincidence that the two DSLs in question in our example happen to be in-house projects.

> Create your own derived version of the generic Haskell builder and use that to build binaries that the Nixpkgs version won't let you build.

Well yes obviously we can fork if our use case can't be supported. Are you uninterested in supporting it?
