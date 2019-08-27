From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libargon2: fixed cross-compilation
Date: Tue, 27 Aug 2019 01:10:54 +0000
Message-ID: <67490.rc317857082@nixpkgs.nixlore.dev>
In-Reply-To: <67490.patch.06073ae7df9f@nixpkgs.nixlore.dev>
References: <67490@nixpkgs.nixlore.dev> <67490.patch.06073ae7df9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67490#discussion_r317857082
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

You should be able to omit the leading `[] ++`.
Note that `stdenv.lib.optional` is supposed to present a single value, but instead you're returning a list. You should either write `stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) ["AR=${stdenv.hostPlatform.config}-ar"]` or `stdenv.lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "AR=${stdenv.hostPlatform.config}-ar"`.
