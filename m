From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.03] openssh: 8.1p1 -> 8.2p1
Date: Sun, 01 Mar 2020 06:10:01 +0000
Message-ID: <81368.rc386080365@nixpkgs.nixlore.dev>
In-Reply-To: <81368.patch.9ea34a5bb877@nixpkgs.nixlore.dev>
References: <81368@nixpkgs.nixlore.dev> <81368.patch.9ea34a5bb877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81368#discussion_r386080365
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfido2/default.nix b/pkgs/development/libraries/libfido2/default.nix
> @@ -1,17 +1,22 @@
> [...]
>    nativeBuildInputs = [ cmake pkgconfig ];
> -  buildInputs = [ libcbor libressl udev ];
> +  buildInputs = [ libcbor libressl ]
> +    ++ stdenv.lib.optionals stdenv.isLinux [ udev ]
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ IOKit ];
>  
> -  cmakeFlags = [ "-DUDEV_RULES_DIR=${placeholder "out"}/etc/udev/rules.d" ];
> +  patches = [ ./detect_apple_ld.patch ];

can this patch be upstreamed and `fetchurl`-ed instead? We usually try to not ship patches inside nixpkgs.
