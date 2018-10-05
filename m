From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, but disable parallel builds on that arch.
Date: Fri, 05 Oct 2018 05:43:41 +0000
Message-ID: <47901.rc222896410@nixpkgs.nixlore.dev>
In-Reply-To: <47901.rc222895616@nixpkgs.nixlore.dev>
References: <47901@nixpkgs.nixlore.dev> <47901.rc222895616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47901#discussion_r222896410
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -48,7 +48,9 @@ in
>  # We cannot enable -j<n> parallelism for libraries because GHC is far more
>  # likely to generate a non-determistic library ID in that case. Further
>  # details are at <https://github.com/peti/ghc-library-id-bug>.
> -, enableParallelBuilding ? (stdenv.lib.versionOlder "7.8" ghc.version && !isLibrary) || stdenv.lib.versionOlder "8.0.1" ghc.version
> +#

It's just a leftover from a rebase. If the owners agree with the substantive changes, I'll fix it.
