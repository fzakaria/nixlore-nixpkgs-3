From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libargon2: fixed cross-compilation
Date: Tue, 27 Aug 2019 10:18:06 +0000
Message-ID: <67490.rc318003473@nixpkgs.nixlore.dev>
In-Reply-To: <67490.rc317857082@nixpkgs.nixlore.dev>
References: <67490@nixpkgs.nixlore.dev> <67490.rc317857082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67490#discussion_r318003473
X-GitHub-Login: aanderse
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

Sorry I didn't say what I meant to say clearly. `li.optional` will present a single value... **as a list**

https://github.com/NixOS/nixpkgs/blob/5026c1ef698936f5f95053e8a034c32ef0c44ff6/lib/lists.nix#L254
