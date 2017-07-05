From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-engine-bluecurve: init at 1.0
Date: Wed, 05 Jul 2017 18:03:38 +0000
Message-ID: <27136.rc125716093@nixpkgs.nixlore.dev>
In-Reply-To: <27136.patch.b5c94380e018@nixpkgs.nixlore.dev>
References: <27136@nixpkgs.nixlore.dev> <27136.patch.b5c94380e018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27136#discussion_r125716093
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/gtk2/gtk-engine-bluecurve/default.nix b/pkgs/misc/themes/gtk2/gtk-engine-bluecurve/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://ftp.gnome.org/pub/gnome/teams/art.gnome.org/archive/themes/gtk2/GTK2-Wonderland-Engine-1.0.tar.bz2";
> +    sha256 = "1nim3lhmbs5mw1hh76d9258c1p923854x2j6i30gmny812c7qjnm";
> +  };
> +
> +  buildInputs = [ pkgconfig intltool gtk2 ];
> +

As `pkgconfig` and `intltool` should only be needed at build time I believe they belong in `nativeBuildInputs`.
