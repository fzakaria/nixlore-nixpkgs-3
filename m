From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: add scour as optional dependency
Date: Sun, 11 Nov 2018 08:57:57 +0000
Message-ID: <49903.rc232479332@nixpkgs.nixlore.dev>
In-Reply-To: <49903.rc231973130@nixpkgs.nixlore.dev>
References: <49903@nixpkgs.nixlore.dev> <49903.rc231973130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49903#discussion_r232479332
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -3,8 +3,11 @@
>  , glibmm, libsigcxx, lcms, boost, gettext, makeWrapper
>  , gsl, python2, poppler, imagemagick, libwpg, librevenge
>  , libvisio, libcdr, libexif, potrace, cmake, hicolor-icon-theme
> +, python2Packages, scourSupport ? true

scour needs to be available as an importable module. The `python2Env` provides a python executable that has access to the specified packages. Inkscape, at some point, records the reference to that Python interpreter, and thus will be able to import the given packages during runtime.
