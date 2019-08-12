From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs infrastructure tracking issue
Date: Mon, 12 Aug 2019 23:18:30 +0000
Message-ID: <66303.c520629534@nixpkgs.nixlore.dev>
In-Reply-To: <66303@nixpkgs.nixlore.dev>
References: <66303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66303#issuecomment-520629534
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO:

> 1. Should these packages be declaring `org` in their `Package-Requires`? It is built-in, after all, but I suspect the Emacs packaging infrastructure assumes byte-compilation at runtime, and not the per-package byte-compilation stage performed by Nix.

Ideally, yes. (E.g. note that Haskell's Cabal packages do explicitly list versions of GHC builtin libraries they use.) In practice, making all of them obey this would be a lot of effort.

> 2. Do we need to manually add builtin libraries to `packageRequires` in case they are also published to an ELPA repo, in order to avoid errors as a result of byte-compilation?

I would rather not, too much effort.

> 3. Could we implicitly add certain builtin libraries from the resolved package set to all packages, in case they are loaded during byte-compilation?

Yes, ideally, there should be a `emacsBuiltin` attrset in `emacsPackages` (of a lowest priority for fixpointing) all pointing to current `emacs`, all of which can then be added as requisites to most packages by default. In such a setup we will, at most, need to manually override `org` and the rest of builtin packages present in other package sets so that they won't depend on themselves when fixpointing.

> 4. Is what we are doing correct at all? Should we defer byte-compilation to the `emacsWithPackages` builder itself, so it has a full `site-lisp` to resolve references during compilation?

That's an option that will solve your issue, but it will not solve the underlying issue. IMHO, broken byte-compilation is just a tip of an iceberg here. E.g., say one package hardcodes a path to binary/script from its dependency while being `make`ed.
