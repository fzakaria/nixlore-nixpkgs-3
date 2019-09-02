From: "dkabot" <dkabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.arc-menu: init at 31
Date: Mon, 02 Sep 2019 23:05:11 +0000
Message-ID: <67964.rc320053721@nixpkgs.nixlore.dev>
In-Reply-To: <67964.rc320051958@nixpkgs.nixlore.dev>
References: <67964@nixpkgs.nixlore.dev> <67964.rc320051958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67964#discussion_r320053721
X-GitHub-Login: dkabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/arc-menu/default.nix b/pkgs/desktops/gnome-3/extensions/arc-menu/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    glib gettext
> +  ];
> +
> +  makeFlags = [ "INSTALL_BASE=$(out)/share/gnome-shell/extensions" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Gnome shell extension designed to replace the standard menu found in Gnome 3";
> +    license = licenses.gpl2;

Ah; missed that there was a distinction.
That should be changed now.
