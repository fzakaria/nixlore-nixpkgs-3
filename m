From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: Fix build for systems without PIE support (armv7l 32 bit)
Date: Sat, 26 Dec 2026 21:52:18 +0000
Message-ID: <607723.rc5062981275@nixpkgs.nixlore.dev>
In-Reply-To: <607723.patch.0296ec1751fb@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev> <607723.patch.0296ec1751fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723#discussion_r5062981275
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226215218.7UrlIWqOL_istSxtglU8NEqLmz60SjCyUPhSil4m9m4@z>

> diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
> @@ -30,14 +33,27 @@ stdenv.mkDerivation {
> [...]
> +      # PT_INTERP that does not exist on NixOS fails with ENOENT and takes all
> +      # password authentication down with it. That is silent at build time, so
> +      # check for it rather than shipping a broken setuid binary.
> +      if ${readelf} -l $out/bin/security-wrapper | grep -q INTERP; then
> +        echo "security-wrapper: expected a static binary, but it is dynamically linked:" >&2
> +        ${readelf} -hld $out/bin/security-wrapper >&2
> +        exit 1
> +      fi

this should arguably be `installCheckPhase`.
