From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-session: init at 4.4.0
Date: Sat, 21 Mar 2020 11:10:58 +0000
Message-ID: <78445.rc395983757@nixpkgs.nixlore.dev>
In-Reply-To: <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
References: <78445@nixpkgs.nixlore.dev> <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78445#discussion_r395983757
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +      --replace "# elogind" "dbus_glib"
> +
> +    sed -i "51i dbus_glib = dependency('dbus-glib-1')" meson.build
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"

This has never been applied. Can I remove that? Should that have worked?
