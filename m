From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Wed, 30 Aug 2017 20:24:18 +0000
Message-ID: <28376.rc136179327@nixpkgs.nixlore.dev>
In-Reply-To: <28376.patch.b0a28f53bac9@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev> <28376.patch.b0a28f53bac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#discussion_r136179327
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -17,30 +17,40 @@ let inherit (stdenv.lib) optional; in
> [...]
>    };
>  
> -  outputs = [ "out" "dev" "lib" ];
> +  outputs = [ "bin" "out" "dev" "lib" ];
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ openssl libev zlib c-ares ]
> +  buildInputs = [ openssl libev zlib c-ares makeWrapper ]

makeWrapper is a nativeBuildInput.
