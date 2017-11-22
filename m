From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-cacher-ng: 0.9.1 -> 3.1
Date: Wed, 22 Nov 2017 07:57:21 +0000
Message-ID: <31924.rc152489431@nixpkgs.nixlore.dev>
In-Reply-To: <31924.patch.d41d43d8503c@nixpkgs.nixlore.dev>
References: <31924@nixpkgs.nixlore.dev> <31924.patch.d41d43d8503c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31924#discussion_r152489431
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apt-cacher-ng/default.nix b/pkgs/servers/http/apt-cacher-ng/default.nix
> @@ -1,17 +1,30 @@
> [...]
>    };
>  
> -  NIX_LDFLAGS = "-lpthread";
>    nativeBuildInputs = [ cmake doxygen pkgconfig ];
> -  buildInputs = [ zlib openssl bzip2 libpthreadstubs ];
> +  buildInputs = [ bzip2 fuse lzma openssl systemd tcp_wrappers zlib ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

this is the default: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L52
