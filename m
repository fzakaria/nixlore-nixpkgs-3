From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 07:30:37 +0000
Message-ID: <49409.rc236966069@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236853892@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236853892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236966069
X-GitHub-Login: jluttine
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

Ok! I thought it'd be more explicit which packages are Python packages and which are system packages. Because there are name collisions at least with `redis`. Or is there some other way to request for the system package `redis` instead of Python package `redis` as an argument? As I needed to use `pkgs` for that, I thought why not use the same for all system packages. But I can remove `pkgs.` from all other except `pkgs.redis` if that's better.
