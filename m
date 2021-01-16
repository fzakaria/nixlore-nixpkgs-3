From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Sat, 16 Jan 2021 16:18:55 +0000
Message-ID: <85613.rc558947907@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc411417910@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc411417910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r558947907
X-GitHub-Login: szlend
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

@iv-nn I think it's fine, forget it. I've seen Nix services do it both ways. Usually using the `/nix/store/...` as the vhost root when it's simple enough, or by copying/symlinking the application into the state directory in more complex cases. I think with plugins it might be complex enough to keep it as it is. Regardless, `nginx.enable = true` is not necessary as you can always point your custom vhost `root` to `pkgs.rutorrent`.
