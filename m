From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet-gtk: init at 0.12.0
Date: Tue, 04 Aug 2020 21:40:55 +0000
Message-ID: <77828.rc465346184@nixpkgs.nixlore.dev>
In-Reply-To: <77828.rc465302538@nixpkgs.nixlore.dev>
References: <77828@nixpkgs.nixlore.dev> <77828.rc465302538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77828#discussion_r465346184
X-GitHub-Login: pstn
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
> +    homepage = https://git.gnunet.org/gnunet-gtk.git;

Good catch. Fixed.
