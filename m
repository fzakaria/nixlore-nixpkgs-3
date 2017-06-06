From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: init at 1.5.8
Date: Tue, 06 Jun 2017 13:45:46 +0000
Message-ID: <26349.rc120364099@nixpkgs.nixlore.dev>
In-Reply-To: <26349.rc120347932@nixpkgs.nixlore.dev>
References: <26349@nixpkgs.nixlore.dev> <26349.rc120347932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26349#discussion_r120364099
X-GitHub-Login: midchildan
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

I initially passed `gtkd.propagatedBuildInputs` to `makeLibraryPath` in the tilix package, but it couldn't generate paths from the `out` output of the dependent packages.
