From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kdeapps 17.04
Date: Mon, 24 Apr 2017 15:28:56 +0000
Message-ID: <25094.rc112978319@nixpkgs.nixlore.dev>
In-Reply-To: <25094.patch.10d329a6d2ed@nixpkgs.nixlore.dev>
References: <25094@nixpkgs.nixlore.dev> <25094.patch.10d329a6d2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25094#discussion_r112978319
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/marble.nix b/pkgs/applications/kde/marble.nix
> @@ -9,9 +11,10 @@ let
>        name = "marble";
>        meta.license = with lib.licenses; [ lgpl21 gpl3 ];
>  
> -      nativeBuildInputs = [ extra-cmake-modules ];
> +      nativeBuildInputs = [ extra-cmake-modules kdoctools perl ];
>        propagatedBuildInputs = [
> -        qtscript qtsvg qtquickcontrols
> +        qtdoc qtscript qtsvg qtquickcontrols qtwebkit shared_mime_info

I think `qtdoc` is usually only needed during the build and not at runtime. If that's true here, could you move this to `nativeBuildInputs`?
