From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet-gtk: init at 0.12.0
Date: Wed, 29 Jan 2020 16:29:53 +0000
Message-ID: <77828.rc372490827@nixpkgs.nixlore.dev>
In-Reply-To: <77828.patch.652fc66c4d8d@nixpkgs.nixlore.dev>
References: <77828@nixpkgs.nixlore.dev> <77828.patch.652fc66c4d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77828#discussion_r372490827
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/gnunet-gtk/default.nix b/pkgs/applications/networking/p2p/gnunet-gtk/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs= [ autoreconfHook wrapGAppsHook pkgconfig ];
> +  buildInputs = [ libgcrypt libextractor libxml2 gnunet gnome3.glade gnutls gtk3 ];
> +
> +  patchPhase = "patchShebangs pixmaps/icon-theme-installer";
> +
> +  meta = with stdenv.lib; {
> +    description = "GNUnet GTK User Interface";
> +    homepage = https://github.com/ajf8/transmission-remote-gtk;

homepage = https://git.gnunet.org/gnunet-gtk.git
