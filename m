From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Synergy building on macOS
Date: Sun, 15 Jul 2018 16:22:13 +0000
Message-ID: <43523.rc202547402@nixpkgs.nixlore.dev>
In-Reply-To: <43523.patch.fe69ee86c8a7@nixpkgs.nixlore.dev>
References: <43523@nixpkgs.nixlore.dev> <43523.patch.fe69ee86c8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43523#discussion_r202547402
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -38,15 +52,19 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  cmakeFlags = lib.optionals stdenv.isDarwin [ "-DOSX_TARGET_MAJOR=10" "-DOSX_TARGET_MINOR=7" ];
> +
>    buildInputs = [
> -    cmake xlibsWrapper libX11 libXi libXtst libXrandr xinput curl openssl
> -  ];
> +    cmake curl openssl
> +  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks;

nit: do this in with callPackage overrides in all-packages.nix
