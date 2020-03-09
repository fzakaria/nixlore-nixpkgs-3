From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Mon, 09 Mar 2020 17:36:27 +0000
Message-ID: <82158.rc389850415@nixpkgs.nixlore.dev>
In-Reply-To: <82158@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#discussion_r389850415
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

I would prefer to just put packages in to `top-level/all-packages.nix` rather than one big expression file. Hiding packages in attribute set also might lead to people packaging an application twice. After all packages should be built without using app images if possible. Having an abstraction is ok, but currently it does not seem to provide enough to justify the abstraction.
