From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbladeRF: 1.4.0 -> 1.9.0
Date: Sun, 07 Jan 2018 11:22:52 +0000
Message-ID: <33551.rc160046595@nixpkgs.nixlore.dev>
In-Reply-To: <33551.patch.f47a05945268@nixpkgs.nixlore.dev>
References: <33551@nixpkgs.nixlore.dev> <33551.patch.f47a05945268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33551#discussion_r160046595
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbladeRF/default.nix b/pkgs/development/libraries/libbladeRF/default.nix
> @@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
>      description = "Supporting library of the BladeRF SDR opensource hardware";
>      license = licenses.lgpl21;
>      maintainers = with maintainers; [ funfunctor ];
> -    platforms = platforms.linux;
> +    platforms = with platforms; linux;

It might work on darwin, if `udev` was made optional.
 However we should probably let somebody test it on the platform first.
