From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delly: 0.8.1 -> 0.8.2
Date: Tue, 11 Feb 2020 07:41:50 +0000
Message-ID: <79778.rc377478563@nixpkgs.nixlore.dev>
In-Reply-To: <79778.rc377431301@nixpkgs.nixlore.dev>
References: <79778@nixpkgs.nixlore.dev> <79778.rc377431301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79778#discussion_r377478563
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/delly/default.nix b/pkgs/applications/science/biology/delly/default.nix
> @@ -2,15 +2,17 @@
> [...]
>        owner = "dellytools";
>        repo = pname;
>        rev = "v${version}";
> -      sha256 = "18gm86j1g1k4z1cjv2m5v9rsl1xqs2w3dhwcsnzx2mhkrvmlc4i1";
> +      sha256 = "14bkmixz7737xj192ww96s3a20zc7xs7r04db8avw3ggi3i1s1cs";
>    };
>  
> +  patches = [ ./htslib.patch ];

`fetchpatch` has an option to exclude certain files
https://github.com/NixOS/nixpkgs/blob/0566b5ce19fabe3c70ab1f56415dd8a019fa0aa8/pkgs/build-support/fetchpatch/default.nix#L12

Don't forget to update the hash every time you change the parameters or fixed-output derivation won't be rebuilt.
