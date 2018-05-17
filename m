From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Thu, 17 May 2018 08:41:50 +0000
Message-ID: <40642.rc188879955@nixpkgs.nixlore.dev>
In-Reply-To: <40642.rc188866604@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.rc188866604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r188879955
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -142,7 +146,9 @@ let
>      (enableFeature enableExecutableProfiling (if versionOlder ghc.version "8" then "executable-profiling" else "profiling"))
>      (enableFeature enableSharedLibraries "shared")
>      (optionalString (versionAtLeast ghc.version "7.10") (enableFeature doCoverage "coverage"))
> -    (optionalString (versionOlder "8.4" ghc.version) (enableFeature enableStaticLibraries "static"))
> +    # --enable-static does not work on windows. This is a bug in GHC.
> +    # --enable-static will pass -staticlib to ghc, which only works for mach-o and elf.
> +    (optionalString (!hostPlatform.isWindows && versionOlder "8.4" ghc.version) (enableFeature enableStaticLibraries "static"))

I'll amend the PR, to 
```
enableStaticLibraries ? !hostPlatform.isWindows
```
and a
```
assert (enableStaticLibraries && hostPlatform.isWindows) "can't use `--enable-static` on windows."
```

The reason why this does not work is not that we can't built static objects, we can, but we can't use
`-staticlib` on ghc on windows. `-staticlib` rolls all dependencies into a combined archive. While this
would work on windows if we used gnu ar and MRI script, GHC can't rely on gnu ar, and as such has
a quck archive concatenation module for gnu and bsd archives only.
