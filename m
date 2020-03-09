From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Mon, 09 Mar 2020 17:47:57 +0000
Message-ID: <82158.rc389857339@nixpkgs.nixlore.dev>
In-Reply-To: <82158.rc389850415@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev> <82158.rc389850415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#discussion_r389857339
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

> "all packages should be built without using app images if possible" 

we are very agree on that, but you know it's not always possible. 

> currently it does not seem to provide enough to justify the abstraction.

I made all my possible to put the interesting stuff in appimageTools instead, but i think i get something useful here too, we still can someapp = appimagePackages.someapp to top-level/all-packages.nix , people would identify clearly it's not a native one.
