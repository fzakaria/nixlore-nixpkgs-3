From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kdeapps 17.04
Date: Mon, 24 Apr 2017 16:06:31 +0000
Message-ID: <25094.rc112988393@nixpkgs.nixlore.dev>
In-Reply-To: <25094.rc112978319@nixpkgs.nixlore.dev>
References: <25094@nixpkgs.nixlore.dev> <25094.rc112978319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25094#discussion_r112988393
X-GitHub-Login: vandenoever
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

It turns out it's not even required for building. I've removed it.
