From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dolphinEmuMaster: Enable Darwin building
Date: Mon, 13 Nov 2017 18:01:46 +0000
Message-ID: <31546.rc150617786@nixpkgs.nixlore.dev>
In-Reply-To: <31546@nixpkgs.nixlore.dev>
References: <31546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31546#discussion_r150617786
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
>      sha256 = "042q1l4708zjn5v72sa9qdvgx173kmy4hbcd23wj5vqd6vbmk6d9";
>    };
>  
> -  nativeBuildInputs = [ perl ];
> +  nativeBuildInputs = [ perl ] ++ stdenv.lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
>  
>    patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''
>      substituteInPlace library/Makefile --replace "-soname" "-install_name"

fixing the `install_name` here to use the absolute store path should allow us to get rid of the postInstall patching.
