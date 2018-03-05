From: "MtP76" <MtP76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding photoflow
Date: Mon, 05 Mar 2018 20:32:23 +0000
Message-ID: <35545.rc172319237@nixpkgs.nixlore.dev>
In-Reply-To: <35545.rc170458472@nixpkgs.nixlore.dev>
References: <35545@nixpkgs.nixlore.dev> <35545.rc170458472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35545#discussion_r172319237
X-GitHub-Login: MtP76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photoflow/default.nix b/pkgs/applications/graphics/photoflow/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "aferrero2707";
> +    repo = "PhotoFlow";
> +    rev = "914561fcb1ca97de4814c4024d9a76e4b435c2af";
> +    sha256 = "06gsw0yhkdnhgcvnbsc5s4agm678ap10djvji8m2qssgnjn26vgs";
> +  };
> +
> +  buildInputs = [ gettext glib libxml2 pkgconfig swig automake gobjectIntrospection cmake libtiff libjpeg fftw exiv2 lensfun gtkmm2 libraw lcms2 libexif vips expat pcre pugixml ];

Photoflow can be compiled with gtkmm3 but unfortunately it's not very usable.
Discussed here: https://discuss.pixls.us/t/help-needed-for-gtk3-theme/5803
