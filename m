From: "bennylb" <bennylb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: add scour as optional dependency
Date: Fri, 09 Nov 2018 04:45:57 +0000
Message-ID: <49903.rc232141616@nixpkgs.nixlore.dev>
In-Reply-To: <49903.rc231973130@nixpkgs.nixlore.dev>
References: <49903@nixpkgs.nixlore.dev> <49903.rc231973130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49903#discussion_r232141616
X-GitHub-Login: bennylb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -3,8 +3,11 @@
>  , glibmm, libsigcxx, lcms, boost, gettext, makeWrapper
>  , gsl, python2, poppler, imagemagick, libwpg, librevenge
>  , libvisio, libcdr, libexif, potrace, cmake, hicolor-icon-theme
> +, python2Packages, scourSupport ? true

I'm relatively new to Nix. I really would like to use the existing `python2Env` but am unsure exactly how passing in `python2Env` and `makeWrapper` to `nativeBuildInputs` make `pythonPackages.scour` visible to `scour.inkscape.py`. I'm assuming `makeWrapper` wraps Inkscape in an executable shell script in which `PATH` and `PYTHONPATH` are set? Is make wrapper just called implicitly when added to `nativeBuildInputs`? I can't find documentation that elaborates on how all of this is achieved. Any suggestions would be much appreciated.
