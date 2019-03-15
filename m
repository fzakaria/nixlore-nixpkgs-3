From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: libdrm, mesa: convert to meson, bump to HEAD
Date: Fri, 15 Mar 2019 01:07:10 +0000
Message-ID: <57562.rc265820379@nixpkgs.nixlore.dev>
In-Reply-To: <57562@nixpkgs.nixlore.dev>
References: <57562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57562#discussion_r265820379
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -59,29 +60,25 @@ let
>    driDrivers =
>      (if dri_ == null
>        then optionals (elem "drm" eglPlatforms) defaultDriDrivers
> -      else dri_) ++ lib.optional stdenv.isLinux "swrast";

I'm not sure where/when to build gallium vs dri `swrast`... Also, do we not want llvmpipe/softpipe in here anywhere?
