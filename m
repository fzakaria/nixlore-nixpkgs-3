From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: unstable-2019-10-30 -> unstable-2020-01-09
Date: Thu, 09 Jan 2020 16:50:05 +0000
Message-ID: <77380.rc364849373@nixpkgs.nixlore.dev>
In-Reply-To: <77380.patch.c976dc165b69@nixpkgs.nixlore.dev>
References: <77380@nixpkgs.nixlore.dev> <77380.patch.c976dc165b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77380#discussion_r364849373
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -27,19 +27,19 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    BUILD_REV_COUNT = src.revCount or 1;
>    RUN_TIME_CLOSURE = pkgs.callPackage ./runtime.nix {};
>  
>    nativeBuildInputs = with pkgs; [ nix direnv which ];
>    buildInputs =
> -    stdenv.lib.optionals stdenv.isDarwin [ CoreServices Security ];
> +    [ pkgs.rustPackages.rustfmt ] ++ stdenv.lib.optionals stdenv.isDarwin [ CoreServices Security ];

Is that a native build input?
