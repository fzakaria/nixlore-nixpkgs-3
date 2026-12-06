From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Sun, 06 Dec 2026 18:46:32 +0000
Message-ID: <598316.rc4818235685@nixpkgs.nixlore.dev>
In-Reply-To: <598316.rc4817382820@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev> <598316.rc4817382820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#discussion_r4818235685
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206184632.WX2QMESJoggvIUP5fEmHECcVOula5TfuIGR4sVaSE1Q@z>

> diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
> @@ -302,6 +302,9 @@ stdenv.mkDerivation (
>      # Just here to avoid rebuilds for now.
>      env.NIX_CFLAGS_COMPILE = "";
>  
> +    # Wine uses, e.g., `arm64ec-windows` instead of `arm64ec-w64-mingw32`, which causes tons of wrapper warnings.
> +    NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = stdenv.hostPlatform.isAarch64;

Yeah. That was a mistake. I’ve fixed it locally, but before I push, I have another response I want to resolve first.
