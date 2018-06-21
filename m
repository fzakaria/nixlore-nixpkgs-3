From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 20:04:49 +0000
Message-ID: <42325.rc197260290@nixpkgs.nixlore.dev>
In-Reply-To: <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197260290
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-latex/default.nix b/pkgs/applications/editors/gnome-latex/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    wrapGAppsHook
> +    itstool
> +    intltool
> +  ];
> +
> +  buildInputs = with gnome3; [
> +    amtk
> +    dconf.dev

Why are you specifically requesting `dconf.dev`? Actually, we should probably build with `--disable-dconf-migration` as we did not have the package before so there are no old GSettings paths to migrate.
