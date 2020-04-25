From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Sat, 25 Apr 2020 17:50:35 +0000
Message-ID: <84449.rc415110253@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc415096376@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc415096376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r415110253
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

>  If it'll work I don't mind but I don't see how making these changes will make such a big difference.

The difference is in the nixpkgs manual

> Add a Qt application to all-packages.nix using libsForQt5.callPackage instead of the usual callPackage. The former ensures that all dependencies are built with the same version of Qt. 

Unfortunately we're intersecting things here, so it applies even though it's not strictly a Qt App.
