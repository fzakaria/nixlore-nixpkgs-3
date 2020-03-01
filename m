From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.03] openssh: 8.1p1 -> 8.2p1
Date: Sun, 01 Mar 2020 11:13:48 +0000
Message-ID: <81368.rc386098871@nixpkgs.nixlore.dev>
In-Reply-To: <81368.rc386080365@nixpkgs.nixlore.dev>
References: <81368@nixpkgs.nixlore.dev> <81368.rc386080365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81368#discussion_r386098871
X-GitHub-Login: prusnak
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

Fixed in 10c787daddb2baceb60fe909971c233de4f0755b
