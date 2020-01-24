From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-session: init at 4.4.0
Date: Fri, 24 Jan 2020 22:41:04 +0000
Message-ID: <78445.rc370873919@nixpkgs.nixlore.dev>
In-Reply-To: <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
References: <78445@nixpkgs.nixlore.dev> <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78445#discussion_r370873919
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      --replace "# elogind" "dbus_glib"
> +
> +    sed -i "51i dbus_glib = dependency('dbus-glib-1')" meson.build
> +  '';
> +
> +  postFixUp = ''
> +    for f in "$out/bin/"*; do
> +      wrapProgram "$f" \

we already have `wrapGAppsHook`, so already wrap applications.

Try extending `gappsWrapperArgs` to avoid wrapping twice.
