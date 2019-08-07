From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Reorganize GNOME tests, re-enable LightDM for release-combined
Date: Wed, 07 Aug 2019 18:51:11 +0000
Message-ID: <66236.rc311709713@nixpkgs.nixlore.dev>
In-Reply-To: <66236.rc311708708@nixpkgs.nixlore.dev>
References: <66236@nixpkgs.nixlore.dev> <66236.rc311708708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66236#discussion_r311709713
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-software/default.nix b/pkgs/desktops/gnome-3/core/gnome-software/default.nix
> @@ -29,13 +35,16 @@ stdenv.mkDerivation rec {
> [...]
> +    fwupd
>    ];
>  
>    mesonFlags = [
>      "-Dubuntu_reviews=false"
>      "-Dgudev=false"
> +  ] ++ stdenv.lib.optionals (!withFwupd) [
> +    "-Dfwupd=false"

I only pushed this so I could see if it would build on the aarch64 builder, or there wasn't other things broken. Currently building fwupd needs ghc which samueldr informed my was broken for him.
