From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Wed, 04 Jul 2018 19:52:57 +0000
Message-ID: <43040.rc200194504@nixpkgs.nixlore.dev>
In-Reply-To: <43040.patch.620238009444@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev> <43040.patch.620238009444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#discussion_r200194504
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -12,33 +11,45 @@ stdenv.mkDerivation rec {
> [...]
> +      ];
>      tdRegexp = lib.concatStringsSep "\\|" toDisable;
>      in lib.optionalString doCheck ''
>        sed '/${tdRegexp}/d' -i test/test-list.h
>      '';
>  
>    nativeBuildInputs = [ automake autoconf libtool pkgconfig ];
> -  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ ApplicationServices CoreServices ];

👍
