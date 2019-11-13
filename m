From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP p11-kit: use meson
Date: Wed, 13 Nov 2019 19:35:38 +0000
Message-ID: <73341.rc345960583@nixpkgs.nixlore.dev>
In-Reply-To: <73341.rc345886437@nixpkgs.nixlore.dev>
References: <73341@nixpkgs.nixlore.dev> <73341.rc345886437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73341#discussion_r345960583
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -16,17 +16,12 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev"];
>    outputBin = "dev";
>  
> -  nativeBuildInputs = [ autoreconfHook pkgconfig which ];
> +  nativeBuildInputs = [ meson pkgconfig which ninja ];
>    buildInputs = [ gettext libffi libiconv libtasn1 ];

Conveniently there's info about gettext at https://p11-glue.github.io/p11-glue/p11-kit/manual/devel-building.html#devel-building-unix
