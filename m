From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal-soft: move cmake to nativeBuildInputs
Date: Mon, 01 May 2017 22:30:21 +0000
Message-ID: <25416.rc114215681@nixpkgs.nixlore.dev>
In-Reply-To: <25416.rc114215469@nixpkgs.nixlore.dev>
References: <25416@nixpkgs.nixlore.dev> <25416.rc114215469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25416#discussion_r114215681
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
> @@ -18,7 +18,9 @@ stdenv.mkDerivation rec {
>      sha256 = "051k5fy8pk4fd9ha3qaqcv08xwbks09xl5qs4ijqq2qz5xaghhd3";
>    };
>  
> -  buildInputs = [ cmake ]
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = []

Agreed, but I wrote it that way for stylistic consistency with the NIX_LDFLAGS definition further down. I could get rid of it anyway, should I?
