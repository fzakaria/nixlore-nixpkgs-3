From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: use openblas, fix build
Date: Wed, 06 May 2020 18:30:47 +0000
Message-ID: <87118.rc421004307@nixpkgs.nixlore.dev>
In-Reply-To: <87118.rc420987322@nixpkgs.nixlore.dev>
References: <87118@nixpkgs.nixlore.dev> <87118.rc420987322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87118#discussion_r421004307
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake perl ];
>  
> -  buildInputs = [ opencv3 gtest blas ]
> +  buildInputs = [ opencv3 gtest openblas ]

is there any need for the actual `blas` package/attr set? Seems to build fine with only the provider
