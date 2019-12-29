From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 12:08:55 +0000
Message-ID: <75798.rc361845851@nixpkgs.nixlore.dev>
In-Reply-To: <75798.rc361816107@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.rc361816107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361845851
X-GitHub-Login: tobim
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

I just tried that. `enableShared` is still required though because the `preInstall` hook fails if shared don't get built, so this does not seem like a big win.
