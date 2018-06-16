From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: init at 0.9.514
Date: Sat, 16 Jun 2018 02:00:26 +0000
Message-ID: <42083.rc195890786@nixpkgs.nixlore.dev>
In-Reply-To: <42083.patch.9ee39c594617@nixpkgs.nixlore.dev>
References: <42083@nixpkgs.nixlore.dev> <42083.patch.9ee39c594617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42083#discussion_r195890786
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lollypop/default.nix b/pkgs/applications/audio/lollypop/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    chmod +x ./meson_post_install.py
> +    patchShebangs ./meson_post_install.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A modern music player for GNOME";
> +    homepage    = https://wiki.gnome.org/Apps/Lollypop;
> +    license     = licenses.gpl3;

Seems to be `licenses.gpl3Plus`, rather: https://gitlab.gnome.org/World/lollypop/blob/master/lollypop/art_album.py#L5
