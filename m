From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Thu, 22 Feb 2018 17:35:54 +0000
Message-ID: <32344.c367759351@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-367759351
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>We can't require that every system in a given asd be compiled.  The simple-date dependency cycle

Maybe it is the other way round — sometimes we want to precompile everything in a tarball, not just a single ASD file.

>We can change how ASDF searches (they have a list of system-locator functions that you can add to), but I'm hesitant to go down that road.

If we go that way, we would probably need to ask the upstream. I do expect upstream to give some advice and not ignore us, but it may be complicated.

>- Use ASDF's ability to compile a system into a single fasl (compile-bundle-op).

I wouldn't expect automagic to work there…

>If you choose not to use sbclWithPackages and instead depend directly on SBCL and the lispPackages, you just won't benefit from pre-compilation.

I wonder if `sbclWithPackages` could be obtained as a cheap side-effect of some attempts to do a better precompilation.

Also, does `ironclad` package get shared between two different `sbclWithPackages` instances?



An approach not among the ones you list: hack *output-translation-function*: we don't care which copy of the ASDF file gets loaded, as long as the precompiled files are found. Every Lisp package would store its file list in nix-support, these would get loaded at the same time as ASDF search path is initialised; when looking for an output translation we say that for everything inside Nix store the proper answer is also in the Nix store, but maybe in a different store path.
