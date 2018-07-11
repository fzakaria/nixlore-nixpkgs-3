From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: backport fix
Date: Wed, 11 Jul 2018 20:03:18 +0000
Message-ID: <43234.rc201822181@nixpkgs.nixlore.dev>
In-Reply-To: <43234.rc201614697@nixpkgs.nixlore.dev>
References: <43234@nixpkgs.nixlore.dev> <43234.rc201614697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43234#discussion_r201822181
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -117,7 +118,12 @@ stdenv.mkDerivation rec {
>      ] ++ stdenv.lib.optional (stdenv.hostPlatform.libc == "musl") "NO_AFFINITY=1"
>      ++ mapAttrsToList (var: val: var + "=" + val) config;
>  
> -  patches = []; # TODO: Remove on next mass-rebuild
> +    patches = [
> +      (fetchpatch {
> +        url = "https://github.com/xianyi/OpenBLAS/pull/1667.patch";

Yes, but since its merged I considered that  safe. I'll change it though.

A little rant: Github didn't notify me about this review. Just swallowed the notification. I was just about to ask for a review when I saw it.
