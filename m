From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Make test parallelism follow enableParallelChecking & NIX_BUILD_CORES
Date: Wed, 30 Dec 2026 11:45:48 +0000
Message-ID: <609398.rc5097620204@nixpkgs.nixlore.dev>
In-Reply-To: <609398.patch.21d80b04f1c0@nixpkgs.nixlore.dev>
References: <609398@nixpkgs.nixlore.dev> <609398.patch.21d80b04f1c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609398#discussion_r5097620204
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230114548.QrXTibnGAiLRZEBKkeZebldHK7npHOWpuqc3yKBuhY0@z>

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

With structuredAttrs, `checkFlags` is already an array on the bash side, so one could (and should) use just `checkFlags` here.
