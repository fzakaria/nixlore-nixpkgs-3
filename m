From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Thu, 12 Dec 2019 21:03:35 +0000
Message-ID: <75138.rc357369665@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r357369665
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  postPatch = ''
> +    chmod +x schemas/meson_install_schemas.py # patchShebangs requires executable file
> +
> +    # seems to be broken in PR, please fix @worldofpeace
> +    mv ./files/usr/bin/pastebin ./scripts/pastebin
> +    mv ./files/usr/bin/upload-system-info ./scripts/upload-system-info
> +    mv ./files/usr/bin/xfce4-set-wallpaper ./scripts/xfce4-set-wallpaper

When I check my github clone these files are in the correct locations. I think it's because how `patchPhase` applies patches. I guess this is fine for now, but could you note it's "The patch application doesn't result in these files being moved properly"?
