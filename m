From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Wed, 24 Oct 2018 20:33:18 +0000
Message-ID: <48926.rc227949486@nixpkgs.nixlore.dev>
In-Reply-To: <48926.rc227681414@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev> <48926.rc227681414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#discussion_r227949486
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -82,4 +26,77 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +      else "0d8ai0wi8drp071acqkm1wv6vyg12010y843y56zzi1pql81xqvx";
> +
> +    inherit meta;
> +  };
> +
> +  libvar = if stdenvNoCC.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
> +in
> +  stdenvNoCC.mkDerivation rec {

I think we have to wrap if we want to maintain the large binaries being in a fixed-output derivation, since otherwise our output hash changes based on `openmp` (or the setupHook arg).  @veprbl's suggestion to expose both attributes instead of keeping the unwrapped one private seems like the best of both worlds, though.
