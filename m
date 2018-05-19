From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Sat, 19 May 2018 06:20:53 +0000
Message-ID: <40642.rc189426747@nixpkgs.nixlore.dev>
In-Reply-To: <40642.rc188866604@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.rc188866604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r189426747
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

I'd rather prefer some runtime flag over a build time flag, or even some runtime support int he form of trying to use an MRI script and falling back to the backup solution.
