From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cabal derivations with `editedCabalFile` field are broken by new hackage metadata revisions
Date: Thu, 23 Apr 2015 23:49:40 +0000
Message-ID: <7532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7532
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The problem

Here's my compiler output:

```
setupCompileFlags: -package-db=/tmp/nix-build-haskell-intervals-0.7.1.drv-0/package.conf.d -j1
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-haskell-prelude-extras-0.4.drv-0/Main.o )
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-parallel-3.2.0.6.drv-0/Main.o )
Linking Setup ...
Linking Setup ...
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-haskell-intervals-0.7.1.drv-0/Main.o )

trying http://hackage.haskell.org/package/lens-4.7/lens.cabal
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 14484    0 14484    0     0  75285      0 --:--:-- --:--:-- --:--:-- 97864
output path ‘/nix/store/jajagqi8sq7rgz2qdlijkgln0mvzc1y6-lens.cabal’ should have sha256 hash ‘0xaprn01zc22h6lgipdifb0r5s7dkc3rpffhrmpj4j6kkixx74d9’, instead has ‘1cbw7p9daamg5c8y98lwgi25dqxxkgj1jgd2m8h81p2lq743dx5v’
building path(s) ‘/nix/store/rmbi6iadjz398lva4ic7hv7vdwbf71is-gtk2hs-buildtools-0.13.0.3’
cannot build derivation ‘/nix/store/swbs9vxibspsbaic2nkxxg3rfmjiv39k-haskell-lens-4.7.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/gcji0idq19pc2jp76lgfnjxrdfyqk2n7-profunctors-4.4.1.tar.gz’
building path(s) ‘/nix/store/6v97xx2pgv7h0rj905hgp58havhgilmw-reflection-1.5.1.2.tar.gz’
building path(s) ‘/nix/store/3r3r60cgybrhphcfnqfiv2f9lcm4q9ca-semigroupoids-4.3.tar.gz’
cannot build derivation ‘/nix/store/fsdcmcbgvsq7adb0x9jw6iwg2v6s0pni-ghc-7.8.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wcv6y6sn6ghv8pz1y25pfxd7abg19n38-haskell-diagrams-builder-0.6.0.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6wkq86x8wm2zv26zdqkb6rjwhk35s70b-diagrams-builder.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ni48c7va6kwj37gz7dcbzr6aibm0jj1f-myEnv.drv’: 1 dependencies couldn't be built
```

Note the mention: `trying http://hackage.haskell.org/package/lens-4.7/lens.cabal`
which according to the output resulted in SHA: `1cbw7p9daamg5c8y98lwgi25dqxxkgj1jgd2m8h81p2lq743dx5v`

but should have given:
‘0xaprn01zc22h6lgipdifb0r5s7dkc3rpffhrmpj4j6kkixx74d9’
## Some supplementary analysis results

Here we see that the actual value has been properly calculated:

```
> $ nix-prefetch-url http://hackage.haskell.org/package/lens-4.7/lens.cabal
...
1cbw7p9daamg5c8y98lwgi25dqxxkgj1jgd2m8h81p2lq743dx5v
```

And that it maps to the fifth metadata revision:

```
> $ nix-prefetch-url http://hackage.haskell.org/package/lens-4.7/revision/5.cabal;
...
1cbw7p9daamg5c8y98lwgi25dqxxkgj1jgd2m8h81p2lq743dx5v
```

Which you can explore here: http://hackage.haskell.org/package/lens-4.7/revisions/.

Now, performing some supplementary queries, we can see that the
expected SHA maps to the first metadata revision.

```
> $ nix-prefetch-url http://hackage.haskell.org/package/lens-4.7/revision/1.cabal;
...
0xaprn01zc22h6lgipdifb0r5s7dkc3rpffhrmpj4j6kkixx74d9
```

Here's the package expressions:

```
  "lens" = callPackage
    ({ mkDerivation, array, base, bifunctors, bytestring, comonad
     , containers, contravariant, deepseq, directory, distributive
     , doctest, exceptions, filepath, free, generic-deriving, ghc-prim
     , hashable, hlint, HUnit, mtl, nats, parallel, primitive
     , profunctors, QuickCheck, reflection, semigroupoids, semigroups
     , simple-reflect, split, tagged, template-haskell, test-framework
     , test-framework-hunit, test-framework-quickcheck2
     , test-framework-th, text, transformers, transformers-compat
     , unordered-containers, vector, void
     }:
     mkDerivation {
       pname = "lens";
       version = "4.7";
       sha256 = "1z2ydc90m0cq76yamdaws4677lpi476f9z25xrz8r7y5kxh2aq4s";
       editedCabalFile = "a991d37b9cd348226fcdd0b99b079bede892c172b1ddf8a88142b01f80cd5775";
       buildDepends = [
         array base bifunctors bytestring comonad containers contravariant
         distributive exceptions filepath free ghc-prim hashable mtl
         parallel primitive profunctors reflection semigroupoids semigroups
         split tagged template-haskell text transformers transformers-compat
         unordered-containers vector void
       ];
       testDepends = [
         base bytestring containers deepseq directory doctest filepath
         generic-deriving hlint HUnit mtl nats parallel QuickCheck
         semigroups simple-reflect split test-framework test-framework-hunit
         test-framework-quickcheck2 test-framework-th text transformers
         unordered-containers vector
       ];
       homepage = "http://github.com/ekmett/lens/";
       description = "Lenses, Folds and Traversals";
       license = stdenv.lib.licenses.bsd3;
     }) {};
```

Whose `editedCabal` file I can match with:

```
> $ curl http://hackage.haskell.org/package/lens-4.7/revision/1.cabal | sha256sum
...
a991d37b9cd348226fcdd0b99b079bede892c172b1ddf8a88142b01f80cd5775
```
## My understanding

I had a cabal nix expression that I could build at some point in time, but now
some time later (such as this case), the package maintainer decides to
update the package's metadata for some reason. Now, I cannot build
my nix expression.

I seem to me that it defeats the purpose of nix / having repeatable
builds.

It seem reasonable to think that we should use the full url to the
specific cabal file revision at the point of generating the expression
(e.g.: http://hackage.haskell.org/package/lens-4.7/revision/1.cabal)
instead of the url to the current revision of the file 
(e.g.: http://hackage.haskell.org/package/lens-4.7/lens.cabal).

That would imply adding a revision field alongside or within `editedCabalFile`
field.

Now I understand that retrieving the revision would have to be automated
if not already as part of _hackage2nix_.
## Meanwhile

Is there any quick fix in the meantime so that I can get my build running
again?
### Update

As a quick fix suggested in [5920#issuecomment-71218347](https://github.com/NixOS/nixpkgs/issues/5920#issuecomment-71218347), I used the following command to
find a new value for the `editedCabalFile`:

```
curl http://hackage.haskell.org/package/lens-4.7/revision/5.cabal | sha256sum
...
bbf436c8c154dc8020aaa23d19e49bbde356447c9ca2e4112baf2ad5d23d7cb1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7532
