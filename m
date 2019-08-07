From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 07 Aug 2019 20:22:40 +0000
Message-ID: <53734.rc311746377@nixpkgs.nixlore.dev>
In-Reply-To: <53734.patch.3f2ba625d676@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.patch.3f2ba625d676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r311746377
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,29 +1,74 @@
> [...]
> +    description = "A simple, extensible literate-programming tool";
> +    homepage = https://www.cs.tufts.edu/~nr/noweb;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ yurrriq ];
> +    platforms = with platforms; linux ++ darwin;
>    };
> -}
> +}; in noweb // { passthru.pkgs = [ noweb.tex ]; }

This is still wrong. The `passthru.pkgs` needs to go in the attrset passed to `stdenv.mkDerivation`.

The whole point of `passthru` is everything in it is added to the resulting derivation at the very end, basically just like `// { … }` does, except since it's one of the attributes given to the call to `mkDerivation` it means overrides will preserve it.

For example, using `//`:
```sh
> nix eval '(with import <nixpkgs> {}; stdenv.mkDerivation { name = "foo"; } // { a = 1; }).a'
1
> # same thing but with an override applied
> nix eval '((with import <nixpkgs> {}; stdenv.mkDerivation { name = "foo"; } // { a = 1; }).overrideAttrs (_: {})).a'
error: attribute 'a' missing, at (string):1:1
```
And now using `passthru`:
```sh
> nix eval '(with import <nixpkgs> {}; stdenv.mkDerivation { name = "foo"; passthru.a = 1; }).a'
1
> # same thing but with an override applied
> nix eval '((with import <nixpkgs> {}; stdenv.mkDerivation { name = "foo"; passthru.a = 1; }).overrideAttrs (_: {})).a'
1
```
The reason for this is the resulting derivation from `stdenv.mkDerivation` has a function `overrideAttrs` which holds onto the original attrset passed to `stdenv.mkDerivation`, and when invoked it passes this set to the argument, merges the resulting attrset with the original one, and re-invokes `stdenv.mkDerivation`. As a result, anything you added to the set after the fact is discarded, because it wasn't captured in the original attrset retained by the call to `overrideAttrs`. This is why `passthru` exists, so anything defined this way is captured in that attrset and preserved across overrides.
