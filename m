From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include Intel's libiomp.so in the MKL RPM unpack
Date: Wed, 19 Dec 2018 20:31:51 +0000
Message-ID: <52543.rc243065428@nixpkgs.nixlore.dev>
In-Reply-To: <52543.patch.c28495ceb727@nixpkgs.nixlore.dev>
References: <52543@nixpkgs.nixlore.dev> <52543.patch.c28495ceb727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52543#discussion_r243065428
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -66,8 +60,8 @@ stdenvNoCC.mkDerivation rec {
>    outputHashAlgo = "sha256";
>    outputHashMode = "recursive";
>    outputHash = if stdenvNoCC.isDarwin
> -    then "1224dln7n8px1rk8biiggf77wjhxh8mzw0hd8zlyjm8i6j8w7i12"
> -    else "0d8ai0wi8drp071acqkm1wv6vyg12010y843y56zzi1pql81xqvx";
> +    then "0000000000000000000000000000000000000000000000000000"

@smaret can you run `nix-build -A mkl` and let me know what the Darwin hash is, as you did last time?
  https://github.com/NixOS/nixpkgs/pull/47182#discussion_r222521464

BTW, is there a way for me to cross compile to Darwin and compute the hash on my own, or is that only available for FOSS platforms?
