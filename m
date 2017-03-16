From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.19.0 -> 1.20.0
Date: Thu, 16 Mar 2017 00:10:50 +0000
Message-ID: <23944.rc106313230@nixpkgs.nixlore.dev>
In-Reply-To: <23944.rc106313094@nixpkgs.nixlore.dev>
References: <23944@nixpkgs.nixlore.dev> <23944.rc106313094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23944#discussion_r106313230
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -17,27 +17,37 @@ with { inherit (stdenv.lib) optional; };
> [...]
> +    sha256 = "fb29d0500b194f11680203aed21aafab241063ec1397cc51ab5cc0957341141b";
>    };
>  
>    outputs = [ "out" "dev" "lib" ];
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ openssl libev zlib libcares ]
> +  buildInputs = [ openssl libev zlib c-ares systemd.dev ]

From my understanding systemd is only used for the server component, maybe this could be a different derivation.
