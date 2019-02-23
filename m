From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Sat, 23 Feb 2019 21:28:17 +0000
Message-ID: <56199.rc259593858@nixpkgs.nixlore.dev>
In-Reply-To: <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r259593858
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -59,7 +58,7 @@ let
>    driDrivers =
>      (if dri_ == null
>        then optionals (elem "drm" eglPlatforms) defaultDriDrivers
> -      else dri_) ++ lib.optional stdenv.isLinux "swrast";

`ERROR:  Problem encountered: The nine state tracker requires gallium softpipe/llvmpipe` so prefer gallium `swrast` as having `swrast` in both `galliumDrivers` and `driDrivers` is bad [1].

[1] https://gitlab.freedesktop.org/mesa/mesa/blob/master/meson.build#L208
