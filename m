From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 16:14:17 +0000
Message-ID: <58634.rc270944832@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270685695@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270685695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270944832
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-icon-theme/default.nix b/pkgs/desktops/deepin/deepin-icon-theme/default.nix
> @@ -1,28 +1,35 @@
> [...]
> -
>      # keep icon-theme.cache
>      sed -i -e 's|\(-rm -f .*/icon-theme.cache\)|# \1|g' Makefile
>    '';
> +  
> +  buildTargets = "all hicolor-links";
> +  installTargets = "install-icons install-cursors";
> +  installFlags = [ "PREFIX=$(out)" ];

Thanks :+1:
