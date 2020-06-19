From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Fri, 19 Jun 2020 11:11:17 +0000
Message-ID: <85613.rc442779961@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc411420899@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc411420899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r442779961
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

Yes, this is better since rutorrent doesn't actually need the rpc mount if it use one of the `rpc` or `httprpc` plugin. Also one could use rtorrent and the rpc mount with some other client (like flood or a mobile client).
