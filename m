From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Thu, 12 Dec 2019 21:18:45 +0000
Message-ID: <75138.rc357375857@nixpkgs.nixlore.dev>
In-Reply-To: <75138.rc357369665@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.rc357369665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r357375857
X-GitHub-Login: mkg20001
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

Added note
