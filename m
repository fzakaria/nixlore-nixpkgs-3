From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Mon, 20 Apr 2020 14:20:47 +0000
Message-ID: <85613.rc411417910@nixpkgs.nixlore.dev>
In-Reply-To: <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r411417910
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

I have to copy instead of symlink the php files because it tries to import files from the `share` directory using a relative path. Using symlink it search relative to the nix store path instead of the `${cfg.home}`.

I find better to use symlink and tried to find a way to configure php so it would import files relative to the symlink and not it's target. I didn't find anything, is it possible? Otherwise I might end up patching the relative paths.
