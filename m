From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Wed, 11 Mar 2020 17:27:50 +0000
Message-ID: <82158.rc391140350@nixpkgs.nixlore.dev>
In-Reply-To: <82158.rc389850415@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev> <82158.rc389850415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#discussion_r391140350
X-GitHub-Login: Mic92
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

Ok. Make it obvious that by doing `someapp = appimagePackages.someapp` looks like a good idea on the second thought - we should do this for all packages with no exception for visibility reasons though. However I would use callPackage in `appimage-packages.nix` for all in this for two reasons: It allows to override dependencies using `override` and one file per package is easier to maintain. We had at some point a huge `pkgs/top-level/python-packages.nix` which was not fun at all.
