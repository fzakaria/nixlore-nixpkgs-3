From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Mon, 27 Feb 2017 04:54:27 +0000
Message-ID: <23199.rc103136517@nixpkgs.nixlore.dev>
In-Reply-To: <23199.rc103096342@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev> <23199.rc103096342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#discussion_r103136517
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -46,14 +47,18 @@ let
>    llvm          = lib.makeBinPath
>                    ([ llvmPackages.llvm ]
>                     ++ lib.optional stdenv.isDarwin llvmPackages.clang);
> +  ghcLibdirLink = runCommand "ghc_libdir" {} ''
> +    mkdir -p '${libDir}'
> +    echo '${ghcLibdir}' > '${libDir}/ghc_libdir_override'

`grep`ing the ghcjs source only shows `ghc_libdir`, so I suspect this was merely intended to plumb the path over in `mv '${libDir}/ghc_libdir_override' '${libDir}/ghc_libdir'`.
