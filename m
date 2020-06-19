From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Fri, 19 Jun 2020 13:04:27 +0000
Message-ID: <85613.rc442828385@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc411420899@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc411420899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r442828385
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +          extraConfig = ''
> +            include ${pkgs.nginx}/conf/scgi_params;
> +            scgi_pass unix:${cfg.rpcSocket};
> +          '';
> +        };
> +
> +        services.rtorrent.configText = ''
> +          schedule = scgi_group,0,0,"execute.nothrow=chown,\":nginx\",(cfg.rpcsock)"

Btw, something related to this that I noticed in the documentation. It's recommended to add this line to rtorrent so that rutorrent plugins get initialized on startup. Otherwise the plugins don't start until you open the ruTorrent client manually.

```
execute2 = {sh,-c,/usr/bin/php /var/www/ruTorrent/php/initplugins.php tom &}
```

https://github.com/Novik/ruTorrent/wiki/Plugins#starting-plugins-with-rtorrent

Though, this is super annoying for a number of reasons:
1. the user (`tom`) depends on the http auth username
2. rtorrent now depends on rutorrent running

I'm not really sure how to approach this one. Maybe we could run it ourselves after ruTorrent starts? Though that still leaves the issue with the http auth user name which would have to be part of the config, or detected by a script scanning through the state dir (`/var/lib/rutorrent`).
