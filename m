From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspades: Fix Darwin build, for 18.09
Date: Thu, 20 Dec 2018 17:18:08 +0000
Message-ID: <52559.rc243352286@nixpkgs.nixlore.dev>
In-Reply-To: <52559.rc243233213@nixpkgs.nixlore.dev>
References: <52559@nixpkgs.nixlore.dev> <52559.rc243233213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52559#discussion_r243352286
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openspades/default.nix b/pkgs/games/openspades/default.nix
> @@ -19,6 +20,15 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      freetype SDL2 SDL2_image libGL zlib curl glew opusfile openal libogg
> +  ] ++ stdenv.lib.optionals stdenv.hostPlatform.isDarwin [
> +    Cocoa
> +  ];
> +
> +  patches = [
> +    (fetchpatch {

Good idea. Done.
