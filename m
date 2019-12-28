From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 18:26:22 +0000
Message-ID: <75798.rc361807638@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.0aeacdeaae6f@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.0aeacdeaae6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361807638
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/woff2/default.nix b/pkgs/development/web/woff2/default.nix
> @@ -15,16 +15,22 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];
> +
>    propagatedBuildInputs = [ brotli ];
>  
>    # without this binaries only get built if shared libs are disable
> -  patchPhase = ''
> +  postPatch = stdenv.lib.optionalString (!static) ''

This could be an `if static then ... else ...`
