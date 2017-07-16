From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sun, 16 Jul 2017 17:31:05 +0000
Message-ID: <27319.c315623995@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-315623995
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if rather than supporting `extend` directory, `makeOverridable` should just detect and wrap it like it does with `overrideAttr`s.

First of all, note that `overrideDerivation` should really put on by `mkDerivation`, not `makeOverridable`/`callPackages`. Then we have:

- `override`: Override args to `callPackage`d function.
- `overrideAttrs`: Override args to `mkDerivation`.
- `overrideDerivation`: Override final value.

As we can see, `callPackage something` (i.e. partially applied `callPackage`) and `mkDerivation` are perfectly analogous.

In general, one can imagine a bunch of functions composed such that the output of one is the input of the next. Each argument set and the final value may also be a fixed point. These combinations stem from a grammar like
```bnf
overridable-thing ::= any-type-not-fixed
                   |  any-type-fixed-point 
                   |  attrset -> overridable-thing
```

@ElvishJerricco's work is strictly better than what exists so far, but handles just the `attrset -> (attset-fixed-point | any-type-not-fixed` cases. I'd ideally like to follow the grammar and make `makeOverridable` responsible for the entire `attrset -> overridable-thing` non-terminal, and then use it in the definition of both `mkDerivation` and `makeOverridable`.
