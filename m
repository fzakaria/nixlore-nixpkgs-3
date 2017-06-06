From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: init at 1.5.8
Date: Tue, 06 Jun 2017 12:46:11 +0000
Message-ID: <26349.rc120347932@nixpkgs.nixlore.dev>
In-Reply-To: <26349.patch.0f93270aba53@nixpkgs.nixlore.dev>
References: <26349@nixpkgs.nixlore.dev> <26349.patch.0f93270aba53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26349#discussion_r120347932
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    atk cairo gdk_pixbuf glib gstreamer gst-plugins-base gtk3 gtksourceview
> +    libgda libpeas librsvg pango vte
> +  ];
> +
> +  installFlags = "prefix=$(out)";
> +
> +  passthru = {
> +    ldLibraries = propagatedBuildInputs;

why add these to `passthru`? First of all, `propagatedBuildInputs` is an attribute that you could use, second of all, why do you even need it? These inputs are propagated, so a derivation depending on this expression will all those to its inputs.
