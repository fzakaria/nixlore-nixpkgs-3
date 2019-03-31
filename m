From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Sun, 31 Mar 2019 21:29:24 +0000
Message-ID: <58634.rc270685695@nixpkgs.nixlore.dev>
In-Reply-To: <58634.patch.ad75a1f1f722@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.patch.ad75a1f1f722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270685695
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

You should (when you can) use `placeholder ''out''` for this.
