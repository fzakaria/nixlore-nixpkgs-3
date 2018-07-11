From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: backport fix
Date: Wed, 11 Jul 2018 09:01:42 +0000
Message-ID: <43234.rc201614697@nixpkgs.nixlore.dev>
In-Reply-To: <43234.patch.d2f0fc1f4142@nixpkgs.nixlore.dev>
References: <43234@nixpkgs.nixlore.dev> <43234.patch.d2f0fc1f4142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43234#discussion_r201614697
X-GitHub-Login: FRidh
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

Doesn't the contents change once someone pushes an update to the PR? I know it's been merged, but still. 
The following should be stable:
https://github.com/xianyi/OpenBLAS/commit/5f2a3c05cd0e3872be3c5686b9da6b627658eeb7.patch
