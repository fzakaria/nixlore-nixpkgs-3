From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Fri, 09 Oct 2015 15:23:31 +0000
Message-ID: <10215.c146902394@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-146902394
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314

> Actually the package sets are already defined to be compiler agnostic, check
> out `pkgs/development/haskell-modules/configuration-lts-3.6.nix`. It's just
> that currently they are only exposed applied to ghc, hence the big long <...>
> in bennof's script to find the original file.

I see a couple caveats with that:
- The LTS configuration sets don't actually define versions for all of the
  packages. They seem to be designed to be applied against a specific package
  set (hence why they're only exposed after being applied to one, I suppose), and
  they function as diffs between the versions in that package set and the versions
  in the LTS version. That is, they only define package versions when the
  package set they're designed for deviates from the LTS version. Otherwise they
  reuse the same package version as is in the set they're applied to. If you apply
  the LTS configuration to a different package set than the one it's intended for,
  you're likely to end up with a set of packages that don't actually match the LTS
  version after all.
- You still have to have **at minimum** a package set per compiler version, **plus** the
  LTS package set (ie. the version set). There are two reasons for this:
  - The LTS package set only defines versions, not build instructions, so you
    still have to have a compiler package set in order to define the build
    instructions. You'd have to have one of these sets per compiler since each
    compiler can end up needing different build instructions.
  - The compiler is defined when the package set is created. You can override it
    (`ghcjsPkgs = haskell.packages.ghcjs.override { ghc = haskellPackages.ghc; }`)
    but that doesn't change the derivations in the package set, which will still
    have the build instructions for the original compiler. Now, it'd seem like you
    could get around this using the LTS sets since you could just apply the same set
    of LTS version overrides to both compiler sets. This way the package sets would
    keep the appropriate build instructions but have the versions overridden to use
    the same versions. The problem there is with the diffing behaviour of the LTS
    sets - some of the package versions could differ in each compiler set and the
    LTS might not define a version override. Thus you'd get different versions
    between the sets.

---

> a derivation by definition has all dependencies resolves exactly--it's an
> exact plan for building something.

Right. I think perhaps my wording was a bit vague and/or incorrect. As a concrete
example, what if package sets weren't sets of derivations but rather sets of
functions that took a compiler and returned a derivation based on that compiler?
``` nix
let pkgs = {
  aeson = compiler:
    if compiler.pname == ghcjs then
      null
    else
      mkDerivation {
        # ...
       }
    ;
  ghcjs-dom = compiler:
    if compiler.pname == ghcjs then
      mkDerivation {
        # ...
        buildDepends = [ self.base self.mtl self.text self.ghcjs-base ];
      }
    else
      mkDerivation {
        # ...
        libraryHaskellDepends = [ base glib gtk3 text transformers webkitgtk3 ];
      }
    ;
```
Obviously the logic code could be improved (and maybe there's a better way to do
this than using functions), but it allows building a package against multiple
compilers (and tries to avoid violating the definition of a derivation!) Passing
in the compiler could obviously be automated by `mkDerivation` as well, for ease
of use.

IMHO it makes sense for a package set to be responsible for package versions and
the items in the set to be the ones responsible for actually getting the package
built. It seems like a better separation of concerns, which could be easier to
maintain and could allow for greater extensibility for future needs.
