From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Fri, 18 May 2018 19:35:07 +0000
Message-ID: <40642.rc189373015@nixpkgs.nixlore.dev>
In-Reply-To: <40642.rc188866604@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.rc188866604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r189373015
X-GitHub-Login: Ericson2314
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

On Nix we do indeed provide GNU ar always, so it would be nice to optionally configure GHC to expect GNU binutils just as one can configure GCC for the same reasons.
