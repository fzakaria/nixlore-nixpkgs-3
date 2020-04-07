From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csxcad: init at 0.6.2
Date: Tue, 07 Apr 2020 18:51:27 +0000
Message-ID: <84644.rc405037358@nixpkgs.nixlore.dev>
In-Reply-To: <84644@nixpkgs.nixlore.dev>
References: <84644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84644#discussion_r405037358
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/CGAL/default.nix b/pkgs/development/libraries/CGAL/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>  
>    # note: optional component libCGAL_ImageIO would need zlib and opengl;
>    #   there are also libCGAL_Qt{3,4} omitted ATM
> -  buildInputs = [ boost gmp mpfr ];
> +  propagatedBuildInputs = [ boost gmp mpfr ];

we should not be propagating build inputs, unless they are required by a .pc
```suggestion
  buildInputs = [ boost gmp mpfr ];
```
