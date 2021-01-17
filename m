From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Sun, 17 Jan 2021 18:46:42 +0000
Message-ID: <85613.c761860255@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#issuecomment-761860255
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I put some more thought into `initplugins.php` and I don't think there's a good way of doing it automagically. The main problem is that the user can change their `basicAuth` settings and the old `share/users/*` directories are gonna stay behind, meaning there is no way to figure out which one is correct. I think we should just make it explicit with a `initPluginsForUser=` configuration option or something like that. This option can be nullable in case no authentication is used. Then we can just add a `oneshot` service like so:

```nix
{
  rutorrent-plugin-init = {
    wantedBy = [ "rtorrent.service" ];
    after = [ "rtorrent.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = [ "${pkgs.php}/bin/php ${cfg.dataDir}/php/initplugins.php ${cfg.initPluginsForUser}" ];
  };
}
```
Either that or use `ExecStartPost=` on rtorrent.

```nix
{
  systemd.services.rtorrent.serviceConfig.ExecStartPost =
    [ "${pkgs.php}/bin/php ${cfg.dataDir}/php/initplugins.php ${cfg.initPluginsForUser}" ];
}
```

What do you think?
