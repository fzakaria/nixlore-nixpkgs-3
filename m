From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Fri, 19 Jun 2020 11:24:29 +0000
Message-ID: <85613.rc442785252@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc411417910@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc411417910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r442785252
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +            before = [ "phpfpm-rutorrent.service" ];
> +            script = ''
> +              ln -sf ${pkgs.rutorrent}/{css,images,js,lang,index.html} ${cfg.home}/
> +              mkdir -p ${cfg.home}/{conf,logs,plugins} ${cfg.home}/share/{settings,torrents,users}
> +              ln -sf ${pkgs.rutorrent}/conf/{access.ini,plugins.ini} ${cfg.home}/conf/
> +              ln -sf ${rutorrentConfig} ${cfg.home}/conf/config.php
> +
> +              cp -r ${pkgs.rutorrent}/php ${cfg.home}/

I like the idea of using bind mounts, it's clever. But I think I would rather mount the store files in the `dataDir` than the other way around.

But seeing your other comment I realise changing `$profilePath` should be enough.
