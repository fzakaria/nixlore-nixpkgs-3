From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Tue, 26 Nov 2019 13:30:31 +0000
Message-ID: <74242.rc350741122@nixpkgs.nixlore.dev>
In-Reply-To: <74242.patch.e1b2e964b938@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.patch.e1b2e964b938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r350741122
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon-old/cinnamon-control-center.nix b/pkgs/desktops/cinnamon-old/cinnamon-control-center.nix
> @@ -0,0 +1,41 @@
> [...]
> +  name = "cinnamon-control-center-${version}";
> +
> +  src = fetchurl {
> +    url = "http://github.com/linuxmint/cinnamon-control-center/archive/${version}.tar.gz";
> +    sha256 = "0kivqdgsf8w257j2ja6fap0dpvljcnb9gphr3knp7y6ma2d1gfv3";
> +  };
> +
> + configureFlags = "--enable-systemd --disable-update-mimedb" ;

`configureFlags` need to be a list.
