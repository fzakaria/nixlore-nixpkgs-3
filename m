From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.no-title-bar: init at 8
Date: Wed, 21 Feb 2018 18:58:50 +0000
Message-ID: <35281.rc169742666@nixpkgs.nixlore.dev>
In-Reply-To: <35281.patch.5118a47baa64@nixpkgs.nixlore.dev>
References: <35281@nixpkgs.nixlore.dev> <35281.patch.5118a47baa64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35281#discussion_r169742666
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix b/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Integrates maximized windows with the top panel";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ svsdep ];
> +    platforms = platforms.linux;
> +    homepage = https://github.com/franglais125/no-title-bar/;

The trailing slash is not needed.
