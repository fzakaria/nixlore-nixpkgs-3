From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Mon, 08 Jun 2020 15:50:49 +0000
Message-ID: <85613.rc436811385@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc411417910@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc411417910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r436811385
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

@iv-nn So I came up with a bit of a magical solution using bind mounts. This is probably even more hacky, but I kind of like it because it leaves the `/var/lib/rutorrent` clear of non-state clutter.

Basiaclly what I do is I set the nginx `root = pkgs.rutorrent`, so it points to the ruTorrent nix store directly. Then I mount the `config.php` file on top of it, along with the whitelisted plugins. I also set the `$profilePath = '${cfg.home}';` so it points directly to the data dir. I do all of this in the phpfpm service file, so we don't even need the setup service.

Here's the modified `phpfpm-rutorrent` service:
```
phpfpm-rutorrent.serviceConfig = {
  ExecStartPre = [
    (pkgs.writeShellScript "setup-rutorrent" ''
      mkdir -p ${cfg.home}/{logs,settings,torrents,users}
      chown -R rutorrent:rutorrent ${cfg.home}/{logs,settings,torrents,users}
      chmod -R 755 ${cfg.home}/{logs,settings,torrents,users}
    '')
  ];
  TemporaryFileSystem = [ "${pkgs.rutorrent}/plugins" ];
  BindReadOnlyPaths = [
    "${rutorrentConfig}:${pkgs.rutorrent}/conf/config.php"
  ] ++ map (p: "${pkgs.rutorrent}/plugins/${p}") cfg.plugins;
};
```
We don't really need to mount the config file though. We could just replace it in the package with an env var pointing to the real config. Like this
```
phpConfig = writeText "config.php" ''
  <?php
    return require(getenv('RUTORRENT_CONFIG'));
  ?>
'';

installPhase = ''
  mkdir -p $out/
  cp -r . $out/
  cp -f ${phpConfig} $out/conf/config.php
'';
```
So I think this is only a problem with plugins.

What do you think? I think if mounting on top of the nix store is ugly, we could also mount the whole app to something like `/var/run/rutorrent`.
