From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Thu, 23 Apr 2020 14:15:42 +0000
Message-ID: <84449.rc413833033@nixpkgs.nixlore.dev>
In-Reply-To: <84449.patch.716c07c73c8a@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.patch.716c07c73c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r413833033
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/qstopmotion/default.nix b/pkgs/applications/video/qstopmotion/default.nix
> @@ -2,7 +2,7 @@
>  , gettext, pkgconfig, libgphoto2, gphoto2, v4l-utils, libv4l, pcre
>  , qwt, extra-cmake-modules }:
>  
> -mkDerivation rec {
> +qt5.mkDerivation rec {

please use this formally since you used the callPackage function to bring the qt specific deriver in scope
```suggestion
mkDerivation rec {
```
