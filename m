From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Thu, 12 Dec 2019 21:55:19 +0000
Message-ID: <75138.rc357391050@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r357391050
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  postPatch = ''
> +    chmod +x schemas/meson_install_schemas.py # patchShebangs requires executable file
> +
> +    # The patch hook fails to move these properly, so postPatch has to do it, remove once PR merged
> +    mv ./files/usr/bin/pastebin ./scripts/pastebin
> +    mv ./files/usr/bin/upload-system-info ./scripts/upload-system-info
> +    mv ./files/usr/bin/xfce4-set-wallpaper ./scripts/xfce4-set-wallpaper
> +

it looks like we need to move icons as well
```
 mv files/usr/share/icons/hicolor icons
```

note you don't need these `./` here in the paths.
