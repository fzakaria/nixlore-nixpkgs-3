From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-session: init at 4.4.0
Date: Tue, 31 Mar 2020 00:11:00 +0000
Message-ID: <78445.rc400568019@nixpkgs.nixlore.dev>
In-Reply-To: <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
References: <78445@nixpkgs.nixlore.dev> <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78445#discussion_r400568019
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    chmod +x data/meson_install_schemas.py # patchShebangs requires executable file
> +    patchShebangs data/meson_install_schemas.py
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix XDG_DATA_DIRS : "${cinnamon-desktop}/share"
> +      --prefix XDG_DATA_DIRS : "${cinnamon-settings-daemon}/etc/xdg"

```suggestion
      --prefix XDG_CONFIG_DIRS : "${cinnamon-settings-daemon}/etc/xdg"
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/core/gnome-session/default.nix#L52

gnome-session uses `--suffix` so people can override which settings-daemon is used (useful for Pantheon to use their g-s-d fork).  But in cinnamon we don't have such a situation so we can just `--prefix`.
