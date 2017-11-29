From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build zopfli on macos
Date: Wed, 29 Nov 2017 17:03:11 +0000
Message-ID: <32176.rc153851516@nixpkgs.nixlore.dev>
In-Reply-To: <32176.rc153848284@nixpkgs.nixlore.dev>
References: <32176@nixpkgs.nixlore.dev> <32176.rc153848284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32176#discussion_r153851516
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zopfli/default.nix b/pkgs/tools/compression/zopfli/default.nix
> @@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # zopfli hard-codes gcc/g++, but we want to build with clang on MacOS
> +  postPatch = stdenv.lib.optionalString stdenv.isDarwin  ''
> +    substituteInPlace Makefile --replace gcc cc --replace g++ c++ --replace -soname -install_name
> +  '';

This is not the only problem with this Makefile. install_name should be absolute, there should be no `.so` on Darwin. I'll remake this as a patch.
