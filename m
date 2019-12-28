From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 22:12:46 +0000
Message-ID: <75798.rc361816107@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.c06a0b2c8cf5@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.c06a0b2c8cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361816107
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -14,56 +15,50 @@ stdenv.mkDerivation rec {
>      owner = "facebook";
>    };
>  
> +  outputs = [ "out" "lib" "dev" ];
> +
> +  buildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
> +
> +  nativeBuildInputs = [ cmake ]

Other option would be to use meson. It should work with this magic:
https://github.com/NixOS/nixpkgs/blob/f373ecec8f49b24c3070ab4f66a680bee06980a5/pkgs/stdenv/adapters.nix#L63
