From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Wed, 11 Mar 2020 17:57:38 +0000
Message-ID: <82158.rc391160136@nixpkgs.nixlore.dev>
In-Reply-To: <82158.rc389850415@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev> <82158.rc389850415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#discussion_r391160136
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/appimage-packages.nix b/pkgs/top-level/appimage-packages.nix
> @@ -0,0 +1,64 @@
> [...]
> +# https://docs.appimage.org/packaging-guide/distribution.html#do-not-put-appimages-into-other-archives
> +
> +
> +let
> +  self = appimagePackages;
> +  appimagePackages = with self; {
> +
> +  buildAppImage = {

yes the main interest was to simplify the maintainer and package work  . Perhaps i better move this buildappimage to appimagetools, and let people creating an one file per package, but the drawback is it's harder to maintain for me as author of buildAppImage. since i've some other nixpkgs job on the fire, i put this on wip again, let's this maturate.
