From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sun, 04 Mar 2018 14:53:15 +0000
Message-ID: <36229.c370235200@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370235200
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Well, for example `helperArgNames` (up to beginning 2016)
>Hm. From what I can surmise from `git log -S helperArgNames` and #4210 the issue with `builderDefsPackage` was that it was more copy-pastey than plain `mkDerivation`s for packages with small number of flags

helperArgNames were criticised separately (and later iterations builderDefsPackage were non-copy-pastey)

>> I wonder is a bot could maintain `nixpkgs-attic` repository
>If nix could partially evaluate and dump code as data (Guix has this for free because they do it in LISP, btw)

Well, Lisp gives you dumping the code, but not proper partial evaluation…

With Nix2.0 `nix edit`, though, it is possible to just grab the leaf package file without even parsing Nix code. Of course, there are packages that won't work like that, but they are a minority. 

>> Yes. Passing the null often allows the expression that doesn't care. Your list of supported overrides is in itself longer than many expressions I have written.
>In which case you could just dump all of it into `required` and get exactly the same lack of extensibility.

In the current style I can still pass `null`. Of course, with `required` I can pass something with an empty `outPath`…

>> so your arguments for USE flag — valid arguments — are arguing for an undesirable tradeoff. 
>Well, whatever. I see your point, you see my point.

I think _our_ value disagreement is mostly that I want to have my LibreOffice from a publically mirrored repository, so I won't simply use SLNOS for everything. Instrumentally, I would also prefer to have the package-database maintenance in Nixpkgs a viable shared resource.

>> Maybe also the distant hope of having static typechecking for Nix one day.
>knowing how nixpkgs does things now: "a-ha-ha".

Hey, that's the point that you _do not_ need to change Nixpkgs much, you can just maintain a small list of weird places (outside Nixpkgs mainline).

>> you do need human input for platforms, you cannot calculate the license in pure Nix
>The reality is that nobody actually cares about the licenses. If you start properly checking them nothing ever evaluates. But the moral of that story is that if people did actually care about the licenses, you could derive them from package deps too.

It is a fun legal exercise just how optional your GPL optional dependency should be before you can say «the source tarball is MIT but once you enable libSomething support the binary is GPLv3+».

Anyway, the dependencies set a bound on the license, but they don't actually guarantee that the output license is exactly that.

>> In general if the expression is hard enough to get right even for one set of options, I would expect supporting more build variants to be even harder.
>I think fuzzing changes that.

Sorry, no. If you need to negotiate with build system to get one variant working, you need to negotiate even more about multiple variants working. Fuzzing may help you notice when it breaks, but when it breaks, it needs fixing, and the initial assumption is that this fixing is complicated.

I will gladly and gratefully accept a counterexample in the form of a working configurable LibreOffice package, but
> No, thanks.

>... but no information about the options. Since options are the hardest part of an expression, it seems easier to me to maintain a parallel set of expressions that "borrow" src, patches and meta from master's expressions and do the rest themselves.

Are you saying that adding options/use-flags everywhere more than doubles the effort?

>> I have been in a discussion whether some attributes in `meta` should _not_ ever exist. A wrapper function which is just a trace-if-desired could be simpler to negotiate into Nixpkgs mainline, and easy to override in the downstream use-case.
>I agree. Fuzzing, though.

What about fuzzing? You just replace «pick the warning» function with «these kinds of problems are just ignored».
