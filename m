From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Sat, 25 Apr 2020 17:32:51 +0000
Message-ID: <84449.rc415107094@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc415096376@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc415096376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r415107094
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

> > The callPackage function doesn't actually bring any extra dependencies. It just brings those attributes into scope. (and ensures correct versions)
> 
> I understand but I don't understand how would you expect (in guvcview) that `stdenv.mkDerivation` will be used if `useGtk == true` vs `libsForQt5.mkDerivation` if `useQt == true`. I guess that's possible using a `let ... in` where the `stdenv` will be chosen but I don't understand what would be the benefit considering the price of readability and that only 1 `qt5` package is used there.


@doronbehar I believe you've misread libsForQt5.**callPackage** for libsForQt5.**mkDerivation**, which doesn't exist.
You simply need to:

```diff
- guvcview = callPackage
+ guvcview = libsForQt5.callPackage
```

to do the first change suggested here.
