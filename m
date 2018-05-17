From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Thu, 17 May 2018 07:50:19 +0000
Message-ID: <40642.rc188866604@nixpkgs.nixlore.dev>
In-Reply-To: <40642.patch.82a847a04b5e@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.patch.82a847a04b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r188866604
X-GitHub-Login: peti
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

If someone requests static builds for a given platform, then it feels like poor style to just ignore the setting and to silently build shared libraries instead. I'd prefer to see this particular limitation expressed as an assertion instead.
