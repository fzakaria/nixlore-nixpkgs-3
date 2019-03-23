From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawpile: add build options and split into multiple top-level attrs
Date: Sat, 23 Mar 2019 10:45:29 +0000
Message-ID: <57573.rc268390460@nixpkgs.nixlore.dev>
In-Reply-To: <57573.rc268323817@nixpkgs.nixlore.dev>
References: <57573@nixpkgs.nixlore.dev> <57573.rc268323817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57573#discussion_r268390460
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
> @@ -25,24 +34,47 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      extra-cmake-modules
>    ];
> -  buildInputs = [
> -    # common deps:
> +  buildInputs =
> +    commonDeps ++
> +    optionals buildClient     (clientDeps ++ clientOptionalDeps) ++

Mostly just laziness :-P

Please see https://github.com/NixOS/nixpkgs/pull/57573#issuecomment-475859339
