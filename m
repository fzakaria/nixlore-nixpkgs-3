From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding photoflow
Date: Sun, 25 Feb 2018 16:37:50 +0000
Message-ID: <35545.rc170458507@nixpkgs.nixlore.dev>
In-Reply-To: <35545.patch.f3045a5af010@nixpkgs.nixlore.dev>
References: <35545@nixpkgs.nixlore.dev> <35545.patch.f3045a5af010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35545#discussion_r170458507
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photoflow/default.nix b/pkgs/applications/graphics/photoflow/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "PhotoFlow";
> +    rev = "914561fcb1ca97de4814c4024d9a76e4b435c2af";
> +    sha256 = "06gsw0yhkdnhgcvnbsc5s4agm678ap10djvji8m2qssgnjn26vgs";
> +  };
> +
> +  buildInputs = [ gettext glib libxml2 pkgconfig swig automake gobjectIntrospection cmake libtiff libjpeg fftw exiv2 lensfun gtkmm2 libraw lcms2 libexif vips expat pcre pugixml ];
> +
> +  enableParallelBuilding = true;

This is not necessary, `cmake` builds in parallel by default.
