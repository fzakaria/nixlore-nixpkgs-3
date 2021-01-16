From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Sat, 16 Jan 2021 11:10:27 +0000
Message-ID: <85613.rc558841076@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc411420899@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc411420899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r558841076
X-GitHub-Login: iv-nn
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

I added a way to change `rtorrent`'s socket group and change it if `rutorrent` is enabled. Should I make a separate PR for the `rtorrent`'s change?

For `initplugins.php` the simplest way would be to let the user do it, just adding some documentation about it.

Or I could check if the nginx vhost has auth and add the config line directly to `rtorrent` config if `rutorrent` is enabled.
