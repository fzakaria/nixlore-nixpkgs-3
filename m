From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libargon2: fixed cross-compilation
Date: Tue, 27 Aug 2019 08:41:17 +0000
Message-ID: <67490.rc317960268@nixpkgs.nixlore.dev>
In-Reply-To: <67490.rc317857082@nixpkgs.nixlore.dev>
References: <67490@nixpkgs.nixlore.dev> <67490.rc317857082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67490#discussion_r317960268
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libargon2/default.nix b/pkgs/development/libraries/libargon2/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "0p4ry9dn0mi9js0byijxdyiwx74p1nr8zj7wjpd1fjgqva4sk23i";
>    };
>  
> +  # Fix cross-compilation
> +  patchPhase = ''
> +    patch Makefile ${./ar.patch}
> +  '';
> +  makeFlags = [] ++ stdenv.lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ["AR=${stdenv.hostPlatform.config}-ar"];

@aanderse The first way seems more logical for me, as (I suppose) it preserves makeFlags as a list. Patch incoming soon!
