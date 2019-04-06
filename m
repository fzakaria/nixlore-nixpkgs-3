From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Haskell dependency when installing a haskellPackage
Date: Sat, 06 Apr 2019 10:12:26 +0000
Message-ID: <24398.c480492236@nixpkgs.nixlore.dev>
In-Reply-To: <24398@nixpkgs.nixlore.dev>
References: <24398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24398#issuecomment-480492236
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti How does one get around this sort if issue:

> the version used during builds is determined by the GHC version because binary is a core library that cannot easily be replaced in user builds.

I assume that's what is happening for me. On nixpkgs revision 6a3f5bcb061e1822f50e299f5616a0731636e4e7 we [can see ](https://raw.githubusercontent.com/NixOS/nixpkgs/6a3f5bcb061e1822f50e299f5616a0731636e4e7/pkgs/development/haskell-modules/hackage-packages.nix) that the versions of `base-compat-batteries` and `bifunctors` seem to agree with what the error message says, yet it still errors:
```
Warning: base-compat-batteries.cabal: Unknown fields: build-tool-depends (line
224)
Fields allowed in this section:
type, main-is, test-module, buildable, build-tools, build-depends,
cpp-options, cc-options, ld-options, pkgconfig-depends, frameworks,
extra-framework-dirs, c-sources, js-sources, default-language,
other-languages, default-extensions, other-extensions, extensions,
extra-libraries, extra-ghci-libraries, extra-lib-dirs, includes,
install-includes, include-dirs, hs-source-dirs, other-modules,
ghc-prof-options, ghcjs-prof-options, ghc-shared-options,
ghcjs-shared-options, ghc-options, ghcjs-options, jhc-options,
hugs-options, nhc98-options
Configuring base-compat-batteries-0.10.1...
Setup: Encountered missing dependencies:
bifunctors >=5.5.2 && <5.6
```
Note that I'm using ghc8.0.2 (`ghc802`) in this build.
