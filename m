From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openresty: 1.9.3.1 -> 1.13.6.1
Date: Sun, 04 Mar 2018 19:35:38 +0000
Message-ID: <36289.rc172061180@nixpkgs.nixlore.dev>
In-Reply-To: <36289.patch.dc8f6337bc6c@nixpkgs.nixlore.dev>
References: <36289@nixpkgs.nixlore.dev> <36289.patch.dc8f6337bc6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36289#discussion_r172061180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
> @@ -1,25 +1,30 @@
> [...]
> -    sha256 = "1fw8yxjndf5gsk44l4bsixm270fxv7f5cdiwzq9ps6j3hhgx5kyv";
> +    url = "http://openresty.org/download/openresty-${version}.tar.gz";
> +    sha256 = "0sv93nw1j597mdpnibmgaa3nnghdk0z6k27vavm8w2c1z9n6w96i";
>    };
>  
> -  buildInputs = [ openssl zlib pcre libxml2 libxslt gd geoip perl ];
> +  nativeBuildInputs = [ openssl zlib pcre libxml2 libxslt gd geoip postgresql ];
> +  buildInputs = [ perl ];

Is it possible that you mixed up `nativeBuildInputs` and `buildInputs`? Libraries should be be in `buildInputs` and native tools (the architecture of the host compiling the package) should be in `nativeBuildInputs`.
