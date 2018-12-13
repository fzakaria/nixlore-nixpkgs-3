From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Thu, 13 Dec 2018 02:00:19 +0000
Message-ID: <48519.rc241250391@nixpkgs.nixlore.dev>
In-Reply-To: <48519.patch.a6f78420085d@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev> <48519.patch.a6f78420085d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#discussion_r241250391
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlb/default.nix b/pkgs/development/libraries/libxmlb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "libxmlb";
> +    rev = version;
> +    sha256 = "037j9fwkzsy3765gl2grkrmbxrfs67wlai213qbgsa5xn6fb8y68";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig gobject-introspection gtk-doc shared-mime-info docbook_xsl docbook_xml_dtd_43 ];
> +
> +  buildInputs = [ glib libuuid python3 ];

I think `python3` here is probably only needed during the build.
