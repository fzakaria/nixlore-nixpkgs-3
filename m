From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm is broken
Date: Sun, 10 May 2015 16:09:06 +0000
Message-ID: <7789.c100661029@nixpkgs.nixlore.dev>
In-Reply-To: <7789@nixpkgs.nixlore.dev>
References: <7789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7789#issuecomment-100661029
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To provide more information about the problem I ran the commands on my machine and pasted the relevant error codes below.

NixOS version
``` bash
$ nixos-version
15.05pre61665.4c01e6d (Dingo)
```
---

**default GHC**
``` bash
$ nix-env -iA nixos.pkgs.haskellngPackages.elm-compiler
... 
In-place registering language-glsl-0.1.1...
Preprocessing executable 'glsl-pprint' for language-glsl-0.1.1...

bin/glsl-pprint.hs:4:8:
    Ambiguous module name ‘Text.PrettyPrint.HughesPJClass’:
      it was found in multiple packages:
      pretty-1.1.2.0@prett_7jIfj8VCGFf1WS0tIQ1XSZ prettyclass-1.0.0.0@prett_2FbqlbOn8rU3vmeTF7SGKM
builder for ‘/nix/store/vkqskg721jsxsbyml4bfq39vrxbj5qc5-haskell-language-glsl-0.1.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/d86b29dpn9gjpj80k4r7bbpwjhl35psz-haskell-elm-compiler-0.15.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/d86b29dpn9gjpj80k4r7bbpwjhl35psz-haskell-elm-compiler-0.15.drv’ failed
```
According to [this issue](https://github.com/noteed/language-glsl/issues/11) the problem lies upstream in language-gsl. There's [a PR that fixes the problem](https://github.com/noteed/language-glsl/pull/10) waiting to be merged.

---

**GHC 7.8.4**
``` bash
$ nix-env -iA nixos.pkgs.haskell-ng.packages.ghc784.elm-compiler
...
[55 of 66] Compiling Test.Property.Arbitrary ( tests/Test/Property/Arbitrary.hs, dist/build/compiler-tests/compiler-tests-tmp/Test/Property/Arbitrary.dyn_o )

tests/Test/Property/Arbitrary.hs:141:11:
    Couldn't match expected type ‘T.Type v’
                with actual type ‘T.AliasType v’
    Relevant bindings include
      rootType :: T.AliasType v
        (bound at tests/Test/Property/Arbitrary.hs:140:28)
      tvars :: [(String, T.Type v)]
        (bound at tests/Test/Property/Arbitrary.hs:140:22)
      tipe :: T.Type v (bound at tests/Test/Property/Arbitrary.hs:132:10)
      shrink :: T.Type v -> [T.Type v]
        (bound at tests/Test/Property/Arbitrary.hs:132:3)
    In the first argument of ‘(:)’, namely ‘rootType’
    In the expression:
      rootType
      : (T.Aliased name <$> shrinkList shrinkPair tvars
         <*> shrink rootType)
builder for ‘/nix/store/xzyhg1b0dkvfihix5462gx0chxi8hvbv-haskell-elm-compiler-0.15.drv’ failed with exit code 1
error: build of ‘/nix/store/xzyhg1b0dkvfihix5462gx0chxi8hvbv-haskell-elm-compiler-0.15.drv’ failed
```
Seems that this is a problem in upstream elm-compiler, see [this issue](https://github.com/elm-lang/elm-compiler/issues/916).
