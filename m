From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal-soft: move cmake to nativeBuildInputs
Date: Mon, 01 May 2017 22:28:41 +0000
Message-ID: <25416.rc114215469@nixpkgs.nixlore.dev>
In-Reply-To: <25416.patch.6130dfd3dcf4@nixpkgs.nixlore.dev>
References: <25416@nixpkgs.nixlore.dev> <25416.patch.6130dfd3dcf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25416#discussion_r114215469
X-GitHub-Login: Mic92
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

the first list should not be necessary.
