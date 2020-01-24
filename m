From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-session: init at 4.4.0
Date: Fri, 24 Jan 2020 22:38:51 +0000
Message-ID: <78445.rc370873295@nixpkgs.nixlore.dev>
In-Reply-To: <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
References: <78445@nixpkgs.nixlore.dev> <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78445#discussion_r370873295
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  mesonFlags = [ "-Dgconf=false" ];
> +
> +  postPatch = ''
> +    chmod +x data/meson_install_schemas.py # patchShebangs requires executable file
> +    patchShebangs data/meson_install_schemas.py
> +
> +    substituteInPlace cinnamon-session/meson.build \
> +      --replace "# elogind" "dbus_glib"

instead of substituteInPlace, better use patches, they fail if they suddenly don't apply anymore.
