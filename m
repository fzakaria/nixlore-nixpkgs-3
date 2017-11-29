From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build zopfli on macos
Date: Wed, 29 Nov 2017 16:52:44 +0000
Message-ID: <32176.rc153848284@nixpkgs.nixlore.dev>
In-Reply-To: <32176.patch.bfd4eae7a2da@nixpkgs.nixlore.dev>
References: <32176@nixpkgs.nixlore.dev> <32176.patch.bfd4eae7a2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32176#discussion_r153848284
X-GitHub-Login: lukateras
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

See https://github.com/NixOS/nixpkgs/issues/32171#issuecomment-347895060.

Linux has `clangStdenv`, and currently package won't build with it, only with default `stdenv`. It would be better if you fix this for all platforms, and not just Darwin:

```
  postPatch = ''
    substituteInPlace Makefile --replace gcc cc --replace g++ c++
  '' + stdenv.lib.optionalString stdenv.isDarwin ''
    substituteInPlace Makefile --replace -soname -install_name
  '';
```

Also, comment is unnecessary.
