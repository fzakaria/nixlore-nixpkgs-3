From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspades: Fix Darwin build, for 18.09
Date: Thu, 20 Dec 2018 11:04:25 +0000
Message-ID: <52559.rc243233213@nixpkgs.nixlore.dev>
In-Reply-To: <52559.patch.d5fe4665667c@nixpkgs.nixlore.dev>
References: <52559@nixpkgs.nixlore.dev> <52559.patch.d5fe4665667c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52559#discussion_r243233213
X-GitHub-Login: timokau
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

Could you add a comment here? As a general policy I think every patch should have at least one line explaining its purpose and (if applicable) its source.
