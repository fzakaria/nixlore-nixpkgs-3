From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 12:41:51 +0000
Message-ID: <49409.rc237067057@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236853892@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236853892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r237067057
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thumbor/default.nix b/pkgs/development/python-modules/thumbor/default.nix
> @@ -27,18 +53,26 @@ buildPythonPackage rec {
> [...]
> +    opencv3
>      webcolors
>      piexif
>      statsd
> +    pkgs.exiftool
> +    pkgs.libjpeg
> +    pkgs.ffmpeg
> +    pkgs.gifsicle

I guess you're right. Some packages have Python bindings with the same name in the Python package set. Adding `pkgs` makes it clearer :+1:
