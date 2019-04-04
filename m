From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilingnome: init at 2019-01-18
Date: Thu, 04 Apr 2019 20:32:55 +0000
Message-ID: <58980.rc272356325@nixpkgs.nixlore.dev>
In-Reply-To: <58980.patch.0ceb51bebd00@nixpkgs.nixlore.dev>
References: <58980@nixpkgs.nixlore.dev> <58980.patch.0ceb51bebd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58980#discussion_r272356325
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/tilingnome/default.nix b/pkgs/desktops/gnome-3/extensions/tilingnome/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  uuid = "tilingnome@rliang.github.com";
> +
> +  meta = with stdenv.lib; {
> +    description = "Tiling window management for GNOME Shell";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ benley ];
> +    homepage = https://github.com/rliang/gnome-shell-extension-tilingnome;
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.linux;
```

Where `platforms` was set for the gnome extensions it's this.
Also don't see it being useful outside of those platforms (where gnome is present).
