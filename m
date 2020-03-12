From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Thu, 12 Mar 2020 16:33:54 +0000
Message-ID: <82158.rc391744715@nixpkgs.nixlore.dev>
In-Reply-To: <82158.rc389850415@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev> <82158.rc389850415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#discussion_r391744715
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

Since we have ~150 recurseIntoAttrs in all-packages.nix, think in a first time that was possible to use that possibility for simplest appimages (not all). But a drawback is to not be able to use other callPackages like qt5.callPackage ( deprecated ? https://nixos.org/nix-dev/2017-February/022900.html ), libsForQt5 ... but i think that's not a real issue since this should make it unnecessary by the buildFHSUserEnv. ( what about python3Packages ? pkgsi686Linux ? ) . So i wonder if i have interest to provide a appimages.callPackage . So for the moment i will just move buildAppImage in appimageTools.
