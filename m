From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: use openblas, fix build
Date: Wed, 06 May 2020 18:29:55 +0000
Message-ID: <87118.rc421003776@nixpkgs.nixlore.dev>
In-Reply-To: <87118.rc420987322@nixpkgs.nixlore.dev>
References: <87118@nixpkgs.nixlore.dev> <87118.rc420987322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87118#discussion_r421003776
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

ah, wasn't aware of the provider usage
