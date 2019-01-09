From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gringo: Switch to the default SCons version
Date: Wed, 09 Jan 2019 18:23:52 +0000
Message-ID: <53566.c452802202@nixpkgs.nixlore.dev>
In-Reply-To: <53566@nixpkgs.nixlore.dev>
References: <53566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53566#issuecomment-452802202
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Thank you very much for your feedback :)

I did some further research on this topic with the following findings:

- The `scons` version does indeed affect the final binary and could therefore change the runtime behaviour
- This change is propagated to `opam` (trough `aspcud`)
- http://potassco.sourceforge.net/ states the following: "Development: The latest gringo source code is available on github.com/potasso/clingo. There are branches for each of the major releases." (cc @hakuch)
- The new webpage (https://potassco.org/clingo/) provides some more information:

> clingo combines both gringo and clasp into a monolithic system. This way it offers more control over the grounding and solving process than gringo and clasp can offer individually - e.g., incremental grounding and solving.

> Both clingo and gringo are released together in one package.

> Attention! The languages of clingo 3 and 4 are not fully compatible because clingo 4 adheres to the recent ASP language standard. For processing legacy encodings, we recommend downloading the latest version of clingo 3 in addition to clingo 4. The language did not change in version 5 but there were many API changes.

And other distributions do not use the older `gringo` package anymore (Debian still provides a package named gringo (https://packages.debian.org/sid/gringo) but the use the source-code from clingo as well).

`clingo` uses `cmake` instead of `scons`.

Running the following worked (not sure if that was what failed or something else, I'm unfortunately not familiar with OCaml):

```
nix-shell -I nixpkgs=. -p opam m4 which
opam install ppx_deriving_yojson
```

I would therefore suggest that we try it again and if it still breaks something we replace `gringo` with `clingo` (we should probably do that anyway).

@henrytill (`opam` maintainer) would you be ok with this? Just want to give you a heads up ;)
@hakuch (`gringo` maintainer) if you have time for it you could try to switch to `clingo`?
