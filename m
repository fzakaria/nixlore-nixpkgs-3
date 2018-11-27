From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Tue, 27 Nov 2018 21:29:52 +0000
Message-ID: <49409.rc236853892@nixpkgs.nixlore.dev>
In-Reply-To: <49409.patch.51f6d7f24465@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.patch.51f6d7f24465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236853892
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

AFAIK it's not needed to include `pkgs` into this expression, adding `exiftool` etc to the argument list should be sufficient
