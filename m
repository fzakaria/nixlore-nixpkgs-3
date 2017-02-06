From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Mon, 06 Feb 2017 15:43:10 +0000
Message-ID: <22285.rc99612747@nixpkgs.nixlore.dev>
In-Reply-To: <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev> <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#discussion_r99612747
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/electricsheep/default.nix b/pkgs/misc/screensavers/electricsheep/default.nix
> @@ -1,22 +1,51 @@
> [...]
> +  '';
> +
> +  configureFlags = [
> +   "CPPFLAGS=-I${pkgs.glee}/include/GL"
> +  ];
> +
> +  preBuild = ''
> +    sed -i 's|/usr|$out|' Makefile

will this get substituted in properly? I'd expect double quotes here, but I can't remember if `make` expands env vars inside makefiles
