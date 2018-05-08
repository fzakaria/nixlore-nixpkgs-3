From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plank: init at 0.11.4
Date: Tue, 08 May 2018 07:26:54 +0000
Message-ID: <40153.rc186638402@nixpkgs.nixlore.dev>
In-Reply-To: <40153.patch.2f9fd6ff591f@nixpkgs.nixlore.dev>
References: <40153@nixpkgs.nixlore.dev> <40153.patch.2f9fd6ff591f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40153#discussion_r186638402
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plank/default.nix b/pkgs/applications/misc/plank/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ vala atk cairo glib glibc gnome3.gnome-menus
> +                  gtk3 gnome3.libgee libwnck3 libX11 libXfixes
> +                  libXi pango gnome3.gnome-common pkgconfig bamf gdk_pixbuf
> +                  libdbusmenu-gtk3 gnome3.dconf ];
> +
> +  propagatedUserEnvPkgs = [
> +    gnome3.dconf
> +  ];

Is not this usually solved by adding `wrapGAppsHook`?
