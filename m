From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Thu, 23 Apr 2020 15:31:22 +0000
Message-ID: <84449.rc413898873@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc413833033@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc413833033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r413898873
X-GitHub-Login: doronbehar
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

It must have got caught in the rebase. Fixed now.
