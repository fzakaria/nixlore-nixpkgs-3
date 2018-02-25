From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding photoflow
Date: Sun, 25 Feb 2018 16:34:35 +0000
Message-ID: <35545.rc170458430@nixpkgs.nixlore.dev>
In-Reply-To: <35545.patch.f3045a5af010@nixpkgs.nixlore.dev>
References: <35545@nixpkgs.nixlore.dev> <35545.patch.f3045a5af010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35545#discussion_r170458430
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photoflow/default.nix b/pkgs/applications/graphics/photoflow/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ gettext glib libxml2 pkgconfig swig automake gobjectIntrospection cmake libtiff libjpeg fftw exiv2 lensfun gtkmm2 libraw lcms2 libexif vips expat pcre pugixml ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "A fully non-destructive photo retouching program providing a complete RAW image editing workflow";
> +    homepage = http://aferrero2707.github.io/PhotoFlow/;
> +    license = stdenv.lib.licenses.gpl3Plus;

You could factor out `stdenv.lib` before the attribute set using `with` construction.
