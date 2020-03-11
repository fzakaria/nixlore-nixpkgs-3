From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Wed, 11 Mar 2020 23:43:00 +0000
Message-ID: <82158.rc391330934@nixpkgs.nixlore.dev>
In-Reply-To: <82158.rc389850415@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev> <82158.rc389850415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#discussion_r391330934
X-GitHub-Login: flokli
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

can't we have `buildAppImage` provided as a library function implementing all the somewhat repetitive bits of packaging a appimage as a nix derivation, and then still `callPackage` it from `all-packages.nix`?

I still like to be able to have packages in `all-packages.nix`, and be able to build them by building the top-level attribute.
Also, I like all the metadata we have, and that each package is in its own directory.

I still don't really see a point in a separate `appimage-packages.nix`, and having them inside a `appimagePackages.*` namespace - I'd say if there's some software only (reasonably) obtainable by extracting it from an appimage, then package it by extracting the appimage, but let's not make the way these are added into nixpkgs more alien than another regular package.

We already do that for some software, be it extracting a `.deb`, `snap` or whatever.
