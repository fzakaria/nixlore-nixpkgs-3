From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Mon, 08 Jun 2020 08:08:29 +0000
Message-ID: <85613.rc436522793@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc411420899@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc411420899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r436522793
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

What if we just document this requirement and add an option to configure the socket group to the rtorrent module?
