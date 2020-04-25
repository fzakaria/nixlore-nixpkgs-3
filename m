From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Sat, 25 Apr 2020 18:12:52 +0000
Message-ID: <84449.rc415114173@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc415096376@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc415096376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r415114173
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
> @@ -13,19 +35,38 @@ stdenv.mkDerivation rec {
> [...]
> +    gsl
> +    libpng
> +    sfml
> +  ] 
> +    ++ stdenv.lib.optionals (pulseaudioSupport) [ libpulseaudio ]
> +    ++ stdenv.lib.optionals (useGtk) [ gtk3 ]
> +    ++ stdenv.lib.optionals (useQt) [
> +      qt5.qtbase

Oh right, I definitely got confused between the differences of `stdenv.mkderivation` and qt's `mkDerivation` vs the differences between `libsForQt5.callPackage` and the regular `callPackage`. So to sum up:

We'll use `stdenv.mkDerivation` while the wrap hooks will be chosen as before but `libsForQt5.callPacakge` will be used unconditionally so when `useQt` is set, mixed qt5 versions won't be used. The later change has no influence on wrapping.
