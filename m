From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Mon, 06 Apr 2020 16:51:49 +0000
Message-ID: <84449.rc404241372@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc404239378@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc404239378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r404241372
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
> @@ -13,19 +13,23 @@ stdenv.mkDerivation rec {
> [...]
> +    intltool
> +    libusb1
> +    libv4l
> +    pkgconfig
> +    portaudio
> +    udev
> +    gsl
> +  ] ++ stdenv.lib.optional pulseaudioSupport libpulseaudio;

Good idea.
