From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing versions of libraries shipped with GHC is hard
Date: Mon, 24 Nov 2014 01:38:55 +0000
Message-ID: <5099.c64144605@nixpkgs.nixlore.dev>
In-Reply-To: <5099@nixpkgs.nixlore.dev>
References: <5099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5099#issuecomment-64144605
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm stuck unable to build `distributive`:
```
Configuring distributive-0.4.4...
Flags chosen: lib-werror=False
Dependency base ==4.*: using base-4.7.0.1
Dependency directory >=1.0: using directory-1.2.1.0
Dependency doctest >=0.9.1: using doctest-0.9.11.1
Dependency filepath >=1.2: using filepath-1.3.0.2
Dependency ghc-prim -any: using ghc-prim-0.3.1.0
Dependency tagged >=0.7 && <1: using tagged-0.7.3
Dependency transformers >=0.2 && <0.5: using transformers-0.4.1.0
Dependency transformers-compat >=0.3 && <1: using transformers-compat-0.3.3
Warning: This package indirectly depends on multiple versions of the same
package. This is highly likely to cause a compile failure.
package ghc-7.8.3 requires transformers-0.3.0.0
package doctest-0.9.11.1 requires transformers-0.3.0.0
package transformers-compat-0.3.3 requires transformers-0.4.1.0
package distributive-0.4.4 requires transformers-0.4.1.0
```
I think this is some issue with unneeded but propagated dependencies, since according to Hackage `distributive` depends on nothing that can bring `doctest` or `ghc` into scope.

Any ideas? I don't want to use `cabal sandbox` for the sake of new `transformers`.
