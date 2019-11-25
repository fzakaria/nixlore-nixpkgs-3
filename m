From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 1.0.13 -> 2.1.0-1
Date: Mon, 25 Nov 2019 22:10:25 +0000
Message-ID: <73353.rc350449437@nixpkgs.nixlore.dev>
In-Reply-To: <73353.rc349944467@nixpkgs.nixlore.dev>
References: <73353@nixpkgs.nixlore.dev> <73353.rc349944467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73353#discussion_r350449437
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -1,37 +1,29 @@
> [...]
> -                  ++ optionals stdenv.isLinux [ utillinux ]
> -                  ++ optionals withGui [ qt4 qrencode ];
> +  buildInputs = [ gtest gmock gmp openssl wget db62 boost17x zlib
> +                  protobuf libevent libsodium librustzcash ]
> +                  ++ optionals stdenv.isLinux [ utillinux ];
>  
> -  configureFlags = [ "--with-boost-libdir=${boost.out}/lib"
> -                   ] ++ optionals withGui [ "--with-gui=qt4" ];

good to know, thanks
