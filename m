From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Sat, 25 Apr 2020 17:23:04 +0000
Message-ID: <84449.rc415105350@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc415096376@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc415096376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r415105350
X-GitHub-Login: worldofpeace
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

> > @doronbehar qt5's mkDerivation doesn't put those attributes in scope. You'll just need to call guvcview with libsForQt5.callPackage.
> 
> But `guvcview` is not necessarily a qt5 application, it can be compiled as a GTK program so how could I incorporate that choice with this approach?

The callPackage function doesn't actually bring any extra dependencies. It just brings those attributes into scope. (and ensures correct versions)
