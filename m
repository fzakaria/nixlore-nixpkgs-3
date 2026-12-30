From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Make test parallelism follow enableParallelChecking & NIX_BUILD_CORES
Date: Wed, 30 Dec 2026 11:48:41 +0000
Message-ID: <609398.rc5097647424@nixpkgs.nixlore.dev>
In-Reply-To: <609398.rc5097620204@nixpkgs.nixlore.dev>
References: <609398@nixpkgs.nixlore.dev> <609398.rc5097620204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609398#discussion_r5097647424
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
> @@ -159,6 +159,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # Test execution defaults to 8 cores
> +  + ''
> +    export CHECK_J=1
> +    if [ "''${enableParallelChecking-1}" ]; then
> +      export CHECK_J=$NIX_BUILD_CORES
> +    fi
> +
> +    checkFlagsArray+=(

I'll try to remember that, thanks!
