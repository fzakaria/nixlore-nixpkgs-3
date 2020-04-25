From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Sat, 25 Apr 2020 17:48:28 +0000
Message-ID: <84449.rc415109934@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc415096376@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc415096376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r415109934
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

> Oh I think I get you now, we'll use libsForQt5.callPackage although not necessarily even a single qt5. dependency is even added to the inputs... 

I don't understand that, the diff I marked here adds `qtbase` to buildInputs incorrectly by referencing `qt5.*`.

> BUT, won't that add wrapQtAppsHook unconditionally? 

Nope, as mentioned the `mkDerivaiton` does this, not the `callPackage` function. I haven't suggested to use qt5's mkDerivation here.
